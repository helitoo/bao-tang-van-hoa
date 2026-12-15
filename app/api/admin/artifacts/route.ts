import { NextRequest, NextResponse } from "next/server";

import { getSupabaseAdmin } from "@/lib/supabaseAdmin";
import { jsonError, NO_STORE, requireAdmin } from "@/lib/adminAuth";
import {
  ARTIFACT_STATUSES,
  cleanKeywords,
  hasKeywords,
  keywordsStale,
  normalize,
  toIndexRow,
  type AdminArtifact,
  type BatchToolId,
} from "@/lib/adminTypes";
import { CATEGORY_ID } from "@/lib/consts/categories";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const PAGE = 1000; // PostgREST max-rows
const SELECT = `
  id, created_at, updated_at, name, short_description, description, main_image_url,
  supporting_image_urls, author, contributor, artifact_date, location,
  coordinates, colors, status, keywords_i18n, keywords_hash,
  artifact_category ( category_id ),
  artifact_collection ( collection_id )
`;

type Row = Omit<AdminArtifact, "category_ids" | "collection_ids"> & {
  artifact_category: { category_id: number }[] | null;
  artifact_collection: { collection_id: number }[] | null;
};

const MAX_SIZE = 200; // the largest table page (PAGE_SIZES in admin/_components/ui)

type Supabase = ReturnType<typeof getSupabaseAdmin>;
type Query = ReturnType<ReturnType<Supabase["from"]>["select"]>;

const toArtifact = ({ artifact_category, artifact_collection, ...rest }: Row): AdminArtifact & { id: number } => ({
  ...rest,
  id: rest.id!,
  coordinates: rest.coordinates?.map(Number) ?? null,
  keywords_i18n: cleanKeywords(rest.keywords_i18n),
  category_ids: (artifact_category || []).map((c) => c.category_id),
  collection_ids: (artifact_collection || []).map((c) => c.collection_id),
});

/** Every matching artifact, newest first, read PAGE rows at a time. */
async function fetchAll<T>(build: () => Query, map: (r: Row) => T) {
  const items: T[] = [];
  for (let from = 0; from < 100 * PAGE; from += PAGE) {
    const { data, error } = await build()
      .order("id", { ascending: false })
      .range(from, from + PAGE - 1)
      .returns<Row[]>();
    if (error) throw new Error(error.message);
    items.push(...(data || []).map(map));
    if (!data || data.length < PAGE) break;
  }
  return items;
}

// ------------------------------------------------------ SQL filters
// The same rules as artifactSeverity / BATCH_NEEDS in lib/adminTypes, as
// PostgREST filters, so the database filters and pages (no full read).
// "Filled" text has a non-blank character (regex \S: false for NULL, '', '  ').
const blankText = (c: string) => [`${c}.is.null`, `${c}.not.match.\\S`];
const emptyList = (c: string) => [`${c}.is.null`, `${c}.eq.{}`];
const filledText = (q: Query, ...cols: string[]) => cols.reduce((q, c) => q.filter(c, "match", "\\S"), q);
const filledList = (q: Query, ...cols: string[]) =>
  cols.reduce((q, c) => q.not(c, "is", null).neq(c, "{}"), q);

// Severity needs artifact_category in the select (it is, in SELECT): no row = no category
const notRed = (q: Query) => filledText(q, "name", "main_image_url").not("artifact_category", "is", null);
const notOrange = (q: Query) => filledText(notRed(q), "short_description", "description");
const PINK_TEXT = ["author", "contributor", "artifact_date", "location"];
const PINK_LISTS = ["coordinates", "colors", "supporting_image_urls"];

function bySeverity(q: Query, severity: string): Query {
  if (severity === "red") {
    return q.or([...blankText("name"), ...blankText("main_image_url"), "artifact_category.is.null"].join(","));
  }
  if (severity === "orange") {
    return notRed(q).or([...blankText("short_description"), ...blankText("description")].join(","));
  }
  if (severity === "pink") {
    return notOrange(q).or([...PINK_TEXT.flatMap(blankText), ...PINK_LISTS.flatMap(emptyList)].join(","));
  }
  return filledList(filledText(notOrange(q), ...PINK_TEXT), ...PINK_LISTS); // "none"
}

// Accent-insensitive name search: every letter matches its accented forms
const ACCENTS: Record<string, string> = {
  a: "aàáảãạăằắẳẵặâầấẩẫậ",
  e: "eèéẻẽẹêềếểễệ",
  i: "iìíỉĩị",
  o: "oòóỏõọôồốổỗộơờớởỡợ",
  u: "uùúủũụưừứửữự",
  y: "yỳýỷỹỵ",
  d: "dđ",
};
function nameRegex(query: string) {
  return [...normalize(query)]
    .map((ch) => {
      const forms = ACCENTS[ch];
      return forms ? `[${forms}${forms.toUpperCase()}]` : ch.replace(/[\\^$.*+?()[\]{}|]/g, "\\$&");
    })
    .join("");
}

function byQuery(q: Query, query: string): Query {
  const regex = nameRegex(query);
  if (/^\d+$/.test(query)) return q.or(`id.eq.${query},name.imatch."${regex}"`);
  return q.filter("name", "imatch", regex);
}

const SEVERITIES = ["red", "orange", "pink", "none"];

/**
 * Admin artifacts table (all statuses), newest first. Modes:
 *   ?page=0&size=100&q=&status=&severity=  one table page: { rows, total }
 *   ?ids=1,2,3                              those full artifacts: { items }
 *   ?todo=1                                 ids each batch tool still has to do: { todo }
 * Filters and paging run in the database; the browser gets one page.
 */
export async function GET(request: NextRequest) {
  const denied = requireAdmin(request);
  if (denied) return denied;

  const sp = request.nextUrl.searchParams;
  const supabase = getSupabaseAdmin();
  const select = (columns = SELECT, count = false) =>
    supabase.from("artifacts").select(columns, count ? { count: "exact" } : undefined) as Query;
  try {
    // ---------------------------------------------------------- full rows
    const idsParam = sp.get("ids");
    if (idsParam !== null) {
      const ids = idsParam
        .split(",")
        .map(Number)
        .filter((n) => Number.isInteger(n) && n > 0)
        .slice(0, MAX_SIZE);
      if (ids.length === 0) return jsonError("Invalid ids", 400);
      const items = await fetchAll(() => select().in("id", ids), toArtifact);
      return NextResponse.json({ items }, { headers: NO_STORE });
    }

    // -------------------------------------------------------- batch todo
    if (sp.has("todo")) {
      const id = (r: Row) => r.id!;
      const [colors, gps, tokenizeRows] = await Promise.all([
        fetchAll(() => filledText(select("id"), "main_image_url").or(emptyList("colors").join(",")), id),
        fetchAll(
          () =>
            filledText(select("id, artifact_category!inner ( category_id )"), "location")
              .eq("artifact_category.category_id", CATEGORY_ID.kt)
              .or(emptyList("coordinates").join(",")),
          id,
        ),
        // Tokenizable rows (light columns); "no keywords or stale" needs the hash, checked here
        fetchAll(
          () =>
            filledText(
              select("id, name, short_description, keywords_i18n, keywords_hash, artifact_category!inner ( category_id )"),
              "name",
              "main_image_url",
              "short_description",
              "description",
            ),
          (r) => r,
        ),
      ]);
      const tokenize = Array.from(
        new Set(
          tokenizeRows
            .filter((r) => {
              const keywords_i18n = cleanKeywords(r.keywords_i18n);
              return !hasKeywords(keywords_i18n) || keywordsStale({ ...r, keywords_i18n });
            })
            .map((r) => r.id!),
        ),
      );
      const todo: Record<BatchToolId, number[]> = { colors, gps: Array.from(new Set(gps)), tokenize };
      return NextResponse.json({ todo }, { headers: NO_STORE });
    }

    // -------------------------------------------------------- table page
    const page = Math.max(0, Math.floor(Number(sp.get("page")) || 0));
    const size = Math.min(MAX_SIZE, Math.max(1, Math.floor(Number(sp.get("size")) || 100)));
    const status = sp.get("status") || "";
    const severity = sp.get("severity") || "";
    const query = (sp.get("q") || "").trim();
    if (status && !ARTIFACT_STATUSES.includes(status as never)) return jsonError("Invalid status", 400);
    if (severity && !SEVERITIES.includes(severity)) return jsonError("Invalid severity", 400);

    const filtered = (q: Query) => {
      if (status) q = q.eq("status", status);
      if (severity) q = bySeverity(q, severity);
      if (query) q = byQuery(q, query);
      return q;
    };
    const { data, error, count } = await filtered(select(SELECT, true))
      .order("id", { ascending: false })
      .range(page * size, page * size + size - 1)
      .returns<Row[]>();
    // PGRST103: the page is past the end (rows were removed meanwhile)
    if (error && error.code !== "PGRST103") throw new Error(error.message);
    let total = count ?? 0;
    if (error) {
      const head = await filtered(supabase.from("artifacts").select(SELECT, { count: "exact", head: true }) as Query);
      total = head.count ?? 0;
    }
    const rows = (error ? [] : data || []).map((r) => toIndexRow(toArtifact(r)));
    return NextResponse.json({ rows, total }, { headers: NO_STORE });
  } catch (err) {
    return jsonError((err as Error).message);
  }
}

// ------------------------------------------------------------------ save
const text = (v: unknown): string | null => {
  const s = typeof v === "string" ? v.trim() : "";
  return s ? s : null;
};
const textList = (v: unknown): string[] | null => {
  const list = Array.isArray(v) ? v.map(text).filter((s): s is string => !!s) : [];
  return list.length ? list : null;
};
const idList = (v: unknown): number[] =>
  Array.from(
    new Set((Array.isArray(v) ? v : []).map(Number).filter((n) => Number.isInteger(n) && n > 0)),
  );

/** Create (no id) or update one artifact together with its relations. */
export async function POST(request: NextRequest) {
  const denied = requireAdmin(request);
  if (denied) return denied;

  let body: Partial<AdminArtifact> & { force?: boolean };
  try {
    body = await request.json();
  } catch {
    return jsonError("Invalid request body", 400);
  }

  if (!ARTIFACT_STATUSES.includes(body.status as never)) {
    return jsonError(`Status must be one of ${ARTIFACT_STATUSES.join(", ")}`, 400);
  }

  let coordinates: number[] | null = null;
  if (Array.isArray(body.coordinates) && body.coordinates.length > 0) {
    coordinates = body.coordinates.map(Number);
    if (coordinates.length !== 2 || coordinates.some((n) => !Number.isFinite(n))) {
      return jsonError("Coordinates must be two numbers: lat, lng", 400);
    }
  }

  const id = body.id == null ? null : Number(body.id);
  if (id !== null && !(Number.isInteger(id) && id > 0)) return jsonError("Invalid id", 400);

  const payload = {
    id,
    name: text(body.name),
    short_description: text(body.short_description),
    description: text(body.description),
    main_image_url: text(body.main_image_url),
    supporting_image_urls: textList(body.supporting_image_urls),
    author: text(body.author),
    contributor: text(body.contributor),
    artifact_date: text(body.artifact_date),
    location: text(body.location),
    coordinates,
    colors: textList(body.colors),
    status: body.status,
    category_ids: idList(body.category_ids),
    collection_ids: idList(body.collection_ids),
    keywords_i18n: cleanKeywords(body.keywords_i18n),
    keywords_hash: text(body.keywords_hash),
    // Optimistic locking: the version the admin loaded, or force to overwrite
    expected_updated_at: text(body.updated_at),
    force: body.force === true,
  };

  const supabase = getSupabaseAdmin();
  const { data, error } = await supabase.rpc("admin_save_artifact", { p: payload });
  if (error) return jsonError(error.message, error.code === "PT409" ? 409 : 500);
  const savedId = Number(data);

  // No revalidation here: edits are published together (POST /api/admin/revalidate)
  const { data: row } = await supabase.from("artifacts").select("updated_at").eq("id", savedId).single();
  return NextResponse.json({ id: savedId, updated_at: row?.updated_at ?? null }, { headers: NO_STORE });
}
