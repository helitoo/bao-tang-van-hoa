import { NextRequest, NextResponse } from "next/server";

import { getSupabaseAdmin } from "@/lib/supabaseAdmin";
import { jsonError, NO_STORE, requireAdmin } from "@/lib/adminAuth";
import {
  ARTIFACT_STATUSES,
  artifactSeverity,
  BATCH_NEEDS,
  BATCH_TOOLS,
  cleanKeywords,
  normalize,
  toIndexRow,
  type AdminArtifact,
  type BatchToolId,
} from "@/lib/adminTypes";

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
async function fetchAll(supabase: Supabase, filter: (q: Query) => Query) {
  const items: (AdminArtifact & { id: number })[] = [];
  for (let from = 0; from < 100 * PAGE; from += PAGE) {
    const { data, error } = await filter(supabase.from("artifacts").select(SELECT))
      .order("id", { ascending: false })
      .range(from, from + PAGE - 1)
      .returns<Row[]>();
    if (error) throw new Error(error.message);
    items.push(...(data || []).map(toArtifact));
    if (!data || data.length < PAGE) break;
  }
  return items;
}

/**
 * Admin artifacts table (all statuses), newest first. Modes:
 *   ?page=0&size=100&q=&status=&severity=  one table page: { rows, total }
 *   ?ids=1,2,3                              those full artifacts: { items }
 *   ?todo=1                                 ids each batch tool still has to do: { todo }
 * A page is read straight from the database unless it filters by severity
 * or by (accent-insensitive) name, which need every row on the server; the
 * browser only ever receives one page.
 */
export async function GET(request: NextRequest) {
  const denied = requireAdmin(request);
  if (denied) return denied;

  const sp = request.nextUrl.searchParams;
  const supabase = getSupabaseAdmin();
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
      const items = await fetchAll(supabase, (q) => q.in("id", ids));
      return NextResponse.json({ items }, { headers: NO_STORE });
    }

    // -------------------------------------------------------- batch todo
    if (sp.has("todo")) {
      const all = await fetchAll(supabase, (q) => q);
      const todo = Object.fromEntries(
        BATCH_TOOLS.map((t) => [t, all.filter(BATCH_NEEDS[t]).map((a) => a.id)]),
      ) as Record<BatchToolId, number[]>;
      return NextResponse.json({ todo }, { headers: NO_STORE });
    }

    // -------------------------------------------------------- table page
    const page = Math.max(0, Math.floor(Number(sp.get("page")) || 0));
    const size = Math.min(MAX_SIZE, Math.max(1, Math.floor(Number(sp.get("size")) || 100)));
    const status = sp.get("status") || "";
    const severity = sp.get("severity") || "";
    const query = (sp.get("q") || "").trim();
    if (status && !ARTIFACT_STATUSES.includes(status as never)) return jsonError("Invalid status", 400);

    const byStatus = (q: Query) => (status ? q.eq("status", status) : q);

    if (!severity && !query) {
      // Straight from the database: one page of rows plus the count
      const { data, error, count } = await byStatus(
        supabase.from("artifacts").select(SELECT, { count: "exact" }),
      )
        .order("id", { ascending: false })
        .range(page * size, page * size + size - 1)
        .returns<Row[]>();
      // PGRST103: the page is past the end (rows were removed meanwhile)
      if (error && error.code !== "PGRST103") throw new Error(error.message);
      let total = count ?? 0;
      if (error) {
        const head = await byStatus(supabase.from("artifacts").select("id", { count: "exact", head: true }));
        total = head.count ?? 0;
      }
      const rows = (error ? [] : data || []).map((r) => toIndexRow(toArtifact(r)));
      return NextResponse.json({ rows, total }, { headers: NO_STORE });
    }

    const q = normalize(query);
    const matched = (await fetchAll(supabase, byStatus)).filter((a) => {
      if (severity && (artifactSeverity(a) || "none") !== severity) return false;
      return !q || String(a.id) === q || normalize(a.name).includes(q);
    });
    const rows = matched.slice(page * size, page * size + size).map(toIndexRow);
    return NextResponse.json({ rows, total: matched.length }, { headers: NO_STORE });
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
