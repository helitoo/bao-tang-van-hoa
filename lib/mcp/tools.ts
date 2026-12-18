/**
 * Tools of the public MCP server (/api/mcp). Read-only: everything comes from
 * the cached public data in lib/serverArtifacts.ts (publishable Supabase key,
 * ACTIVE artifacts only). The visitor's own agent does the reasoning; these
 * functions only look things up and always return links to cite.
 */

import type { Artifact, ArtifactSummary } from "@/contexts/artifact";
import { locales, type Locale } from "@/lib/lang";
import { CATEGORY_GROUPS, getCategoryNames } from "@/lib/consts/categories";
import { PRESET_COLORS } from "@/lib/consts/colors";
import { filterSetUrl, type FilterSet } from "@/lib/searchFilters";
import { cleanCats, cleanColors, cleanKeywords, cleanText } from "@/lib/filterValidation";
import { parseExplicitCoords } from "@/lib/geoCoords";
import { REFERENCES, REFERENCE_BY_ID, REFERENCE_KINDS, type Reference, type ReferenceKind } from "@/lib/references";
import { foldAccents } from "@/lib/search";
import {
  fetchArtifactsServer,
  getArtifactByIdServer,
  getCollectionByIdServer,
  getCollectionSummariesServer,
  getHomeStatsServer,
  getMapArtifactsServer,
  getRelatedArtifactsServer,
  searchArtifactsServer,
} from "@/lib/serverArtifacts";
import { idFromInput, parseSiteUrl } from "./parseSiteUrl";
import { buildConceptBrief, MAX_BRIEF_ARTIFACTS, MAX_BRIEF_FACTS, PURPOSES, type Purpose } from "./conceptBrief";
import { BooksNotInstalled, MAX_BOOK_PAGES, MAX_BOOK_QUERIES, pageOut, referenceOfBookName, searchBookPages } from "./bookPages";
import { artifactById, booksNamedIn, getSourceIndex, keyUnder, referencesOfHost, sourceHost, sourceKey } from "./sources";

export const SITE_NAME = "Hàm Anh Các (含英閣)";
/** The public site: static, on Cloudflare Pages. Same variable and default as next.config.ts. */
export const siteUrl = () => (process.env.SITE_URL || "https://ham-anh-cac.pages.dev").replace(/\/$/, "");
/** The static site has no language prefix: "/vi/artifact/1" -> "<site>/artifact/1". */
export const sitePageUrl = (path: string) => siteUrl() + path.replace(/^\/(vi|en|fr|zh|ja|ko)(?=[/?#]|$)/, "");

/** Raised for bad input or a missing item: returned to the agent as a tool error. */
export class ToolError extends Error {}

type Args = Record<string, unknown>;
type JsonSchema = Record<string, unknown>;

export type ToolDef = {
  name: string;
  title: string;
  description: string;
  inputSchema: JsonSchema;
  run: (args: Args) => Promise<unknown>;
};

// ------------------------------------------------------------------ helpers
const MAX_LIMIT = 50;

function localeArg(v: unknown, link?: unknown): Locale {
  if (typeof v === "string" && locales.includes(v)) return v as Locale;
  // No locale given: keep the language of a pasted link
  if (typeof link === "string" && link.includes("/")) return parseSiteUrl(link)?.locale ?? "vi";
  return "vi";
}

function intArg(v: unknown, fallback: number, min: number, max: number): number {
  const n = typeof v === "number" ? v : typeof v === "string" ? parseInt(v, 10) : NaN;
  return Number.isFinite(n) ? Math.min(max, Math.max(min, Math.trunc(n))) : fallback;
}

function stringArg(v: unknown, name: string, max = 300): string {
  const s = cleanText(v, max);
  if (!s) throw new ToolError(`"${name}" is required.`);
  return s;
}

const truncate = (s: string, max: number) => (s.length > max ? `${s.slice(0, max).trimEnd()}…` : s);

const artifactUrl = (locale: Locale, id: string) => sitePageUrl(`/${locale}/artifact/${id}`);
const collectionUrl = (locale: Locale, id: string) => sitePageUrl(`/${locale}/collection/${id}`);
const referencesUrl = (locale: Locale) => sitePageUrl(`/${locale}/references`);

function summaryOut(a: ArtifactSummary, locale: Locale) {
  return {
    id: a.id,
    name: a.name,
    short_description: a.short_description || "",
    artifact_date: a.artifact_date || "",
    category_names: getCategoryNames(a.categories || [], locale),
    image: a.main_image || "",
    url: artifactUrl(locale, a.id),
  };
}

function httpLinks(list: string[] | undefined): string[] {
  return (list || []).filter((s) => s.startsWith("http://") || s.startsWith("https://"));
}

function artifactOut(a: Artifact, locale: Locale) {
  const sources = httpLinks(a.sources);
  return {
    id: a.id,
    name: a.name,
    short_description: a.short_description || "",
    description: a.description || "",
    artifact_date: a.artifact_date || "",
    location: a.location || "",
    coordinates: parseExplicitCoords(a.coordinates) ?? undefined,
    categories: a.categories || [],
    category_names: getCategoryNames(a.categories || [], locale),
    colors: (a.colors || "").split(/\s+/).filter(Boolean),
    author: a.author || "",
    contributor: a.contributor || "",
    published: a.public_date || "",
    image: a.main_image || "",
    supporting_images: httpLinks(a.supporting_images),
    source_url: a.source_url || sources[0] || undefined,
    sources: sources.length > 0 ? sources : undefined,
    url: artifactUrl(locale, a.id),
  };
}

const LOCALE_PROP = {
  type: "string",
  enum: locales,
  default: "vi",
  description:
    "Language of category names and of the returned page links. Artifact texts are always Vietnamese.",
};

// -------------------------------------------------------------- the tools
async function searchArtifacts(args: Args, pageOverride?: number, filtersOverride?: FilterSet) {
  const locale = localeArg(args.locale);
  const cats = cleanCats(args.categories);
  const colors = cleanColors(args.colors);
  const filters: FilterSet = filtersOverride ?? {
    query: cleanText(args.query, 200),
    keywords: cleanKeywords(args.keywords),
    cats,
    excludeCats: cleanCats(args.exclude_categories).filter((id) => !cats.includes(id)),
    colors,
    excludeColors: cleanColors(args.exclude_colors).filter((c) => !colors.includes(c)),
  };
  const limit = intArg(args.limit, 20, 1, MAX_LIMIT);
  const page = pageOverride ?? intArg(args.page, 1, 1, 10_000);
  const result = await searchArtifactsServer(filters, page, locale, limit);
  return {
    total: result.total,
    page: result.page,
    total_pages: result.totalPages,
    applied_filters: {
      query: filters.query || undefined,
      keywords: filters.keywords.length ? filters.keywords : undefined,
      categories: filters.cats.length ? getCategoryNames(filters.cats, locale) : undefined,
      exclude_categories: filters.excludeCats.length ? getCategoryNames(filters.excludeCats, locale) : undefined,
      colors: filters.colors.length ? filters.colors : undefined,
      exclude_colors: filters.excludeColors.length ? filters.excludeColors : undefined,
    },
    search_url: sitePageUrl(filterSetUrl(locale, filters)),
    items: result.items.map((a) => summaryOut(a, locale)),
    hint:
      result.total === 0
        ? "No match. Use fewer categories (they are AND-ed), drop colors, or try other Vietnamese keywords/synonyms."
        : result.page < result.totalPages
          ? "More results: call again with page + 1, or call get_artifact for full details."
          : undefined,
  };
}

async function getArtifact(args: Args) {
  const locale = localeArg(args.locale, args.id_or_url);
  const id = idFromInput(stringArg(args.id_or_url, "id_or_url", 500), "artifact");
  const a = id ? await getArtifactByIdServer(id) : undefined;
  if (!a) throw new ToolError(`No public artifact with id "${id || args.id_or_url}". Use search_artifacts to find ids.`);
  const out: Record<string, unknown> = artifactOut(a, locale);
  if (args.include_related !== false) {
    const rel = await getRelatedArtifactsServer(a);
    out.collections = Object.entries(rel.collectionNames).map(([cid, name]) => ({
      id: cid,
      name,
      url: collectionUrl(locale, cid),
    }));
    out.same_collection = rel.sameCollection.slice(0, 6).map((x) => summaryOut(x, locale));
    out.similar = rel.similar.slice(0, 6).map((x) => summaryOut(x, locale));
  }
  return out;
}

async function listCollections(args: Args) {
  const locale = localeArg(args.locale);
  const cols = await getCollectionSummariesServer();
  return {
    total: cols.length,
    items: cols.map((c) => ({
      id: c.id,
      name: c.name,
      description: truncate(c.description || "", 300),
      artifact_count: c.count,
      url: collectionUrl(locale, c.id),
    })),
  };
}

async function getCollection(args: Args) {
  const locale = localeArg(args.locale, args.id_or_url);
  const id = idFromInput(stringArg(args.id_or_url, "id_or_url", 500), "collection");
  const col = id ? await getCollectionByIdServer(id) : undefined;
  if (!col) throw new ToolError(`No collection with id "${id || args.id_or_url}". Use list_collections to find ids.`);
  const limit = intArg(args.limit, 20, 1, MAX_LIMIT);
  const totalPages = Math.max(1, Math.ceil(col.artifacts.length / limit));
  const page = Math.min(intArg(args.page, 1, 1, 10_000), totalPages);
  return {
    id: col.id,
    name: col.name,
    description: col.description || "",
    url: collectionUrl(locale, col.id),
    artifact_count: col.artifacts.length,
    page,
    total_pages: totalPages,
    items: col.artifacts.slice((page - 1) * limit, page * limit).map((a) => summaryOut(a, locale)),
  };
}

async function listCategories(args: Args) {
  const locale = localeArg(args.locale);
  const stats = await getHomeStatsServer();
  return {
    note: "categories filters are AND-ed: an artifact must have every id given. Use 1-2 at a time.",
    groups: CATEGORY_GROUPS.map((g) => ({
      group: g.title[locale] || g.title.vi,
      categories: g.options.map((o) => ({
        id: o.id,
        name: o.name[locale] || o.name.vi,
        name_vi: o.name.vi,
        artifact_count: stats.categoryCounts[o.id] ?? 0,
      })),
    })),
    preset_colors: PRESET_COLORS.map((c) => ({ hex: c.hex, name: c.name[locale] || c.name.en || c.name.vi })),
  };
}

async function getMapArtifacts(args: Args) {
  const locale = localeArg(args.locale);
  const b = (args.bbox && typeof args.bbox === "object" ? args.bbox : null) as Record<string, unknown> | null;
  const num = (v: unknown) => (typeof v === "number" && Number.isFinite(v) ? v : undefined);
  const [s, w, n, e] = b ? [num(b.south), num(b.west), num(b.north), num(b.east)] : [];
  const all = await getMapArtifactsServer();
  const inBox = all.filter(
    ({ coords: [lat, lng] }) =>
      (s === undefined || lat >= s) &&
      (n === undefined || lat <= n) &&
      (w === undefined || lng >= w) &&
      (e === undefined || lng <= e),
  );
  const limit = intArg(args.limit, 50, 1, 200);
  return {
    total: inBox.length,
    map_url: sitePageUrl(`/${locale}/map`),
    items: inBox.slice(0, limit).map((a) => ({
      id: a.id,
      name: a.name,
      short_description: a.short_description || "",
      artifact_date: a.artifact_date || "",
      location: a.location || "",
      lat: a.coords[0],
      lng: a.coords[1],
      url: artifactUrl(locale, a.id),
    })),
  };
}

async function getSiteStats(args: Args) {
  const locale = localeArg(args.locale);
  const [stats, cols] = await Promise.all([getHomeStatsServer(), getCollectionSummariesServer()]);
  const top = Object.entries(stats.categoryCounts)
    .map(([id, count]) => ({ id: Number(id), count }))
    .sort((a, b) => b.count - a.count)
    .slice(0, 15)
    .map(({ id, count }) => ({ id, name: getCategoryNames([id], locale), artifact_count: count }));
  return {
    site: SITE_NAME,
    url: siteUrl(),
    artifact_count: stats.total,
    collection_count: cols.length,
    top_categories: top,
  };
}

// -------------------------------------------- references (the Library page)
const REFERENCES_PAGE = 20;
const MAX_CITING = 50;

/** Collections holding the scanned pages of a book: named after it. */
async function bookCollections(x: Reference, locale: Locale) {
  if (x.kind !== "book") return undefined;
  const cols = (await getCollectionSummariesServer()).filter((c) => booksNamedIn(c.name).some((b) => b.id === x.id));
  return cols.length ? cols.map((c) => ({ id: c.id, name: c.name, url: collectionUrl(locale, c.id) })) : undefined;
}

function referenceOut(x: Reference, citing: number) {
  return {
    id: x.id,
    kind: x.kind,
    title: x.title,
    title_vi: x.title_vi,
    description: x.description,
    author: x.author,
    year: x.year,
    languages: x.languages,
    url: x.url,
    online: Boolean(x.url),
    citing_artifact_count: citing,
  };
}

async function listReferences(args: Args) {
  const locale = localeArg(args.locale);
  const kind = typeof args.kind === "string" && REFERENCE_KINDS.includes(args.kind as ReferenceKind) ? (args.kind as ReferenceKind) : undefined;
  const language = cleanText(args.language, 8).toLowerCase();
  const q = foldAccents(cleanText(args.query, 120).toLowerCase());
  const index = getSourceIndex(await fetchArtifactsServer());
  const items = REFERENCES.filter(
    (x) =>
      (!kind || x.kind === kind) &&
      (!language || x.languages.includes(language)) &&
      (!q ||
        foldAccents(`${x.title} ${x.title_vi || ""} ${x.description || ""} ${x.author || ""}`.toLowerCase()).includes(q)),
  );
  const limit = intArg(args.limit, REFERENCES_PAGE, 1, MAX_LIMIT);
  const totalPages = Math.max(1, Math.ceil(items.length / limit));
  const page = Math.min(intArg(args.page, 1, 1, 10_000), totalPages);
  const langCount: Record<string, number> = {};
  for (const x of REFERENCES.filter((x) => x.kind === "book")) for (const l of x.languages) langCount[l] = (langCount[l] || 0) + 1;
  return {
    total: items.length,
    page,
    total_pages: totalPages,
    references_url: referencesUrl(locale),
    book_languages: langCount,
    items: await Promise.all(
      items.slice((page - 1) * limit, page * limit).map(async (x) => ({
        ...referenceOut(x, index.byReference.get(x.id)?.length ?? 0),
        collections: await bookCollections(x, locale),
      })),
    ),
    note:
      "Metadata only: the site does not host the text of these works. Items with a url can be read there. citing_artifact_count = artifacts that link to the item in their sources or name the book in their text. collections = collections holding scanned pages of the book: read them with get_collection.",
  };
}

async function getReference(args: Args) {
  const locale = localeArg(args.locale);
  const id = stringArg(args.id, "id", 80);
  const x = REFERENCE_BY_ID.get(id);
  if (!x) throw new ToolError(`No Library item "${id}". Call list_references for ids.`);
  const all = await fetchArtifactsServer();
  const index = getSourceIndex(all);
  const ids = index.byReference.get(x.id) || [];
  const byId = artifactById(all);
  const limit = intArg(args.limit, 20, 1, MAX_CITING);
  return {
    ...referenceOut(x, ids.length),
    collections: await bookCollections(x, locale),
    references_url: referencesUrl(locale),
    citing_artifacts: ids
      .slice(0, limit)
      .map((aid) => byId.get(aid))
      .filter((a): a is Artifact => !!a)
      .map((a) => summaryOut(a, locale)),
    hint:
      ids.length > 0
        ? undefined
        : x.kind === "book"
          ? "No artifact cites this book yet. Its scanned pages, if any, are in collections (read them with get_collection); search_book_pages searches its text."
          : "No artifact links to this item yet. Search artifacts by its subject with search_artifacts or build_concept_brief.",
  };
}

async function searchSources(args: Args) {
  const locale = localeArg(args.locale);
  const raw = cleanText(args.domain_or_url, 500);
  const all = await fetchArtifactsServer();
  const index = getSourceIndex(all);
  const label = (host: string) => referencesOfHost(host).map((x) => ({ id: x.id, title: x.title }));

  if (!raw) {
    const top = Array.from(index.byHost, ([host, ids]) => ({ host, artifact_count: ids.length }))
      .sort((a, b) => b.artifact_count - a.artifact_count)
      .slice(0, intArg(args.limit, 30, 1, MAX_LIMIT));
    return {
      artifacts_with_sources: index.keysById.size,
      artifact_count: all.length,
      source_sites: index.byHost.size,
      top_sites: top.map((t) => ({ ...t, references: label(t.host).length ? label(t.host) : undefined })),
      hint: "Call again with domain_or_url (a site like archive.org, or a full page link) to list the artifacts taken from it.",
    };
  }

  const key = sourceKey(raw.includes("://") ? raw : `https://${raw}`);
  if (!key) throw new ToolError("Give a domain (e.g. archive.org) or a full http(s) link.");
  const isSite = !key.includes("/");
  const host = sourceHost(key);
  const ids: string[] = [];
  for (const [aid, keys] of index.keysById) {
    const hit = isSite
      ? keys.some((k) => {
          const h = sourceHost(k);
          return h === host || h.endsWith(`.${host}`);
        })
      : keys.some((k) => keyUnder(k, key));
    if (hit) ids.push(aid);
  }
  const byId = artifactById(all);
  const limit = intArg(args.limit, 20, 1, MAX_LIMIT);
  return {
    source: key,
    references: label(host).length ? label(host) : undefined,
    artifact_count: ids.length,
    items: ids
      .slice(0, limit)
      .map((aid) => byId.get(aid))
      .filter((a): a is Artifact => !!a)
      .map((a) => ({
        ...summaryOut(a, locale),
        matching_sources: (a.sources || []).filter((s) => {
          const k = sourceKey(s);
          return k && (isSite ? sourceHost(k) === host || sourceHost(k).endsWith(`.${host}`) : keyUnder(k, key));
        }),
      })),
  };
}

// ----------------------------------------------------------- book pages
async function bookPages(args: Args) {
  const raw = Array.isArray(args.queries) ? args.queries : [args.query ?? args.queries];
  const queries = Array.from(new Set(raw.map((q) => cleanText(q, 120)).filter(Boolean))).slice(0, MAX_BOOK_QUERIES);
  if (queries.length === 0) throw new ToolError('Give "queries": 1-4 wordings, e.g. ["rites funéraires", "tang lễ"].');
  const bookId = args.book_id == null || args.book_id === "" ? null : intArg(args.book_id, 0, 1, Number.MAX_SAFE_INTEGER);
  const limit = intArg(args.limit, 5, 1, MAX_BOOK_PAGES);
  try {
    const rows = await searchBookPages(queries, bookId || null, limit);
    return {
      available: true,
      queries,
      pages: rows.map((r) => pageOut(r, referenceOfBookName)),
      note:
        rows.length === 0
          ? "No page matched. Books are mostly French (60%) and Vietnamese (40%): give a French and a Vietnamese wording."
          : "text is OCR or a transcription of the page. Quote it only when quote_ok is true; otherwise check image_url first. Cite book, page_label (or page_no) and image_url.",
    };
  } catch (err) {
    if (!(err instanceof BooksNotInstalled)) throw err;
    return {
      available: false,
      queries,
      pages: [],
      note: "The text of the books is not online yet. Use list_references for the books, their links and the collections holding their scanned pages.",
    };
  }
}

// --------------------------------------------------- concept / comparison
async function conceptBrief(args: Args) {
  const locale = localeArg(args.locale, args.collection);
  const topic = cleanText(args.topic, 120);
  const rawCol = cleanText(args.collection, 500);
  const collectionId = rawCol ? idFromInput(rawCol, "collection") : "";
  if (rawCol && !collectionId) throw new ToolError(`"collection" must be a collection id or its link.`);
  const cats = cleanCats(args.categories);
  if (!topic && !collectionId && cats.length === 0) {
    throw new ToolError(`Give at least one of "topic", "collection" or "categories".`);
  }
  const purpose = cleanText(args.purpose, 20) || "other";
  if (!PURPOSES.includes(purpose as Purpose)) throw new ToolError(`"purpose" must be one of: ${PURPOSES.join(", ")}.`);
  return buildConceptBrief(
    {
      topic,
      purpose: purpose as Purpose,
      collectionId,
      cats,
      limit: intArg(args.max_artifacts, 8, 1, MAX_BRIEF_ARTIFACTS),
      maxFacts: intArg(args.max_facts, 24, 1, MAX_BRIEF_FACTS),
      locale,
    },
    { artifactUrl, collectionUrl, referencesUrl, sitePageUrl },
  );
}

async function compareArtifacts(args: Args) {
  const locale = localeArg(args.locale);
  const raw = Array.isArray(args.ids_or_urls) ? args.ids_or_urls : [];
  const ids = Array.from(
    new Set(raw.map((v) => idFromInput(cleanText(v, 500), "artifact")).filter(Boolean)),
  ).slice(0, 6);
  if (ids.length < 2) throw new ToolError(`"ids_or_urls" needs 2 to 6 artifact ids or links.`);
  const all = await fetchArtifactsServer();
  const byId = artifactById(all);
  const found = ids.map((id) => byId.get(id));
  const missing = ids.filter((_, i) => !found[i]);
  const items = found.filter((a): a is Artifact => !!a);
  if (items.length < 2) throw new ToolError(`Not enough public artifacts among: ${ids.join(", ")}.`);
  const index = getSourceIndex(all);
  const common = <T,>(lists: T[][]) => lists.reduce((acc, l) => acc.filter((x) => l.includes(x)));
  const sharedCats = common(items.map((a) => a.categories || []));
  const sharedCols = common(items.map((a) => a.collections || []));
  return {
    shared_categories: getCategoryNames(sharedCats, locale),
    shared_collections: sharedCols.map((id) => ({ id, url: collectionUrl(locale, id) })),
    missing: missing.length ? missing : undefined,
    items: items.map((a) => ({
      id: a.id,
      name: a.name,
      artifact_date: a.artifact_date || "",
      location: a.location || "",
      category_names: getCategoryNames(a.categories || [], locale),
      only_here: getCategoryNames((a.categories || []).filter((c) => !sharedCats.includes(c)), locale),
      short_description: a.short_description || "",
      description: truncate(a.description || "", 1200),
      references_cited: (index.referencesByArtifact.get(a.id) || []).map((lid) => REFERENCE_BY_ID.get(lid)?.title),
      image: a.main_image || "",
      url: artifactUrl(locale, a.id),
    })),
    hint: "Descriptions are cut at 1200 characters; call get_artifact for the full text.",
  };
}

async function openUrl(args: Args) {
  const raw = stringArg(args.url, "url", 2000);
  const t = parseSiteUrl(raw);
  if (!t) throw new ToolError("Not a valid link. Give a link of this site, e.g. " + `${siteUrl()}/artifact/1`);
  const base = { locale: t.locale };
  switch (t.kind) {
    case "artifact":
      return { page_type: "artifact", ...(await getArtifact({ ...base, id_or_url: t.id })) };
    case "collection":
      return { page_type: "collection", ...(await getCollection({ ...base, id_or_url: t.id })) };
    case "collections":
      return { page_type: "collection_list", ...(await listCollections(base)) };
    case "search":
      return { page_type: "search", ...(await searchArtifacts({ ...base, limit: 20 }, t.page, t.filters)) };
    case "map":
      return { page_type: "map", ...(await getMapArtifacts(base)) };
    case "references":
      return { page_type: "references", ...(await listReferences({ ...base, limit: MAX_LIMIT })) };
    case "home":
      return { page_type: "home", ...(await getSiteStats(base)) };
    default:
      throw new ToolError(
        `This page (${t.path}) has no structured data. Supported links: /{locale}/artifact/{id}, /{locale}/collection/{id}, /{locale}/collection, /{locale}/search?..., /{locale}/map, /{locale}/references, /{locale}.`,
      );
  }
}

// ------------------------------------------------------------ definitions
const idOrUrl = (what: string) => ({
  type: "string",
  description: `${what} id, or a full link to its page on ${siteUrl()}`,
});

export const TOOLS: ToolDef[] = [
  {
    name: "open_url",
    title: "Open a page of the site",
    description:
      `Return the data behind a link of ${SITE_NAME} (${siteUrl()}) that the user pasted: an artifact page, a collection, the collection list, a search page with its filters, the map, the Library (/references) or the home page. Use this first whenever the user gives a link of this site.`,
    inputSchema: {
      type: "object",
      properties: { url: { type: "string", description: "A link of this site" } },
      required: ["url"],
    },
    run: openUrl,
  },
  {
    name: "search_artifacts",
    title: "Search artifacts",
    description: `Search the archive of Vietnamese cultural artifacts (objects, statues, ceramics, architecture, paintings, documents, costumes...). Names and descriptions are in Vietnamese.
Filters combine with AND:
- query: free text, every word must match (accent-insensitive, typo tolerant). Leave empty when filtering only by category.
- keywords: Vietnamese words or 2-word phrases WITH accents (e.g. "rồng", "trống đồng", "gốm"); an artifact matches ANY of them. Add synonyms. Use for subjects without a category.
- categories: ids from list_categories; the artifact must have ALL of them, so use 1-2. Prefer categories for eras, dynasties, religions, genres and regions.
- exclude_categories, colors, exclude_colors (preset hex from list_categories).
Returns summaries with a page url for each artifact; call get_artifact for the full description. Cite artifacts as [name](url).`,
    inputSchema: {
      type: "object",
      properties: {
        query: { type: "string", maxLength: 200 },
        keywords: { type: "array", items: { type: "string", maxLength: 40 }, maxItems: 8 },
        categories: { type: "array", items: { type: "integer" }, maxItems: 4 },
        exclude_categories: { type: "array", items: { type: "integer" }, maxItems: 4 },
        colors: { type: "array", items: { type: "string", pattern: "^#[0-9a-fA-F]{6}$" }, maxItems: 3 },
        exclude_colors: { type: "array", items: { type: "string", pattern: "^#[0-9a-fA-F]{6}$" }, maxItems: 3 },
        page: { type: "integer", minimum: 1, default: 1 },
        limit: { type: "integer", minimum: 1, maximum: MAX_LIMIT, default: 20 },
        locale: LOCALE_PROP,
      },
    },
    run: (args) => searchArtifacts(args),
  },
  {
    name: "get_artifact",
    title: "Get an artifact",
    description:
      "Full record of one artifact: description, era, location, coordinates, categories, author, sources, images, its collections and similar artifacts. Cite it as [name](url).",
    inputSchema: {
      type: "object",
      properties: {
        id_or_url: idOrUrl("Artifact"),
        include_related: { type: "boolean", default: true, description: "Add its collections and similar artifacts" },
        locale: LOCALE_PROP,
      },
      required: ["id_or_url"],
    },
    run: getArtifact,
  },
  {
    name: "list_collections",
    title: "List collections",
    description: "Every themed collection of the archive, with its artifact count and link.",
    inputSchema: { type: "object", properties: { locale: LOCALE_PROP } },
    run: listCollections,
  },
  {
    name: "get_collection",
    title: "Get a collection",
    description: "A collection's description and its artifacts (A-Z, paged).",
    inputSchema: {
      type: "object",
      properties: {
        id_or_url: idOrUrl("Collection"),
        page: { type: "integer", minimum: 1, default: 1 },
        limit: { type: "integer", minimum: 1, maximum: MAX_LIMIT, default: 20 },
        locale: LOCALE_PROP,
      },
      required: ["id_or_url"],
    },
    run: getCollection,
  },
  {
    name: "list_categories",
    title: "List categories and colors",
    description:
      "The category ids (customs & religion, genre, era/dynasty, region) with artifact counts, and the preset colors. Call it before filtering search_artifacts by category or color.",
    inputSchema: { type: "object", properties: { locale: LOCALE_PROP } },
    run: listCategories,
  },
  {
    name: "get_map_artifacts",
    title: "Artifacts on the map",
    description: "Architecture and heritage sites that have coordinates, optionally inside a bounding box.",
    inputSchema: {
      type: "object",
      properties: {
        bbox: {
          type: "object",
          properties: {
            south: { type: "number" },
            west: { type: "number" },
            north: { type: "number" },
            east: { type: "number" },
          },
        },
        limit: { type: "integer", minimum: 1, maximum: 200, default: 50 },
        locale: LOCALE_PROP,
      },
    },
    run: getMapArtifacts,
  },
  {
    name: "get_site_stats",
    title: "Archive overview",
    description: "How many artifacts and collections the archive holds, and its largest categories.",
    inputSchema: { type: "object", properties: { locale: LOCALE_PROP } },
    run: getSiteStats,
  },
  {
    name: "list_references",
    title: "List the Library (research books, museums, sources)",
    description: `The Library of ${SITE_NAME} (${siteUrl()}/references): old books and research works (mostly French and Vietnamese, some Hán văn), museums, fan pages, groups and online resources the archive draws on. Filter by kind, language (fr, vi, en, lzh) or words of the title/author. Metadata only, with a link when the work is online and how many artifacts cite it.`,
    inputSchema: {
      type: "object",
      properties: {
        kind: { type: "string", enum: REFERENCE_KINDS },
        language: { type: "string", description: "Language of the work: fr, vi, en, lzh (Hán văn)" },
        query: { type: "string", maxLength: 120, description: "Words of the title, Vietnamese title, author or note (accents optional)" },
        page: { type: "integer", minimum: 1, default: 1 },
        limit: { type: "integer", minimum: 1, maximum: MAX_LIMIT, default: REFERENCES_PAGE },
        locale: LOCALE_PROP,
      },
    },
    run: listReferences,
  },
  {
    name: "get_reference",
    title: "Get a Library item",
    description: "One Library item (book, museum, page, resource) and the artifacts whose sources link to it.",
    inputSchema: {
      type: "object",
      properties: {
        id: { type: "string", description: "Item id from list_references, e.g. book-rituel-funeraire" },
        limit: { type: "integer", minimum: 1, maximum: MAX_CITING, default: 20 },
        locale: LOCALE_PROP,
      },
      required: ["id"],
    },
    run: getReference,
  },
  {
    name: "search_sources",
    title: "Where artifacts come from",
    description:
      "Provenance of the archive. Without arguments: the sites artifacts cite most (museums, archives, articles). With domain_or_url (a site such as archive.org, or a page link): the artifacts taken from it, with the matching source links. Use it to check where a claim comes from.",
    inputSchema: {
      type: "object",
      properties: {
        domain_or_url: { type: "string", maxLength: 500 },
        limit: { type: "integer", minimum: 1, maximum: MAX_LIMIT, default: 20 },
        locale: LOCALE_PROP,
      },
    },
    run: searchSources,
  },
  {
    name: "search_book_pages",
    title: "Search inside the old books",
    description:
      "Full-text search in the scanned pages of the old books of the Library (mostly French, some Vietnamese, Hán characters only as notes). Returns pages with their text, page label and image link, best first. Give 1-4 wordings in the books' languages, e.g. [\"rites funéraires\", \"tang lễ\"]. Says available=false while the book text is not online yet.",
    inputSchema: {
      type: "object",
      properties: {
        queries: { type: "array", items: { type: "string", maxLength: 120 }, minItems: 1, maxItems: MAX_BOOK_QUERIES },
        book_id: { type: "integer", minimum: 1, description: "Only this book (book_id from an earlier result)" },
        limit: { type: "integer", minimum: 1, maximum: MAX_BOOK_PAGES, default: 5 },
      },
      required: ["queries"],
    },
    run: bookPages,
  },
  {
    name: "build_concept_brief",
    title: "Concept brief with sourced facts",
    description: `Material to write about a topic from the archive (story, game, video script, lesson, design): the best matching artifacts, facts copied word for word from their descriptions (each with its artifact link), their collections, related Library items and usage rules. Give a short topic of 2-4 Vietnamese words (e.g. "rồng thời Lý", "áo nhật bình"), a collection, categories, or a mix. Write only from the returned facts and follow usage_rules.`,
    inputSchema: {
      type: "object",
      properties: {
        topic: { type: "string", maxLength: 120 },
        purpose: {
          type: "string",
          enum: [...PURPOSES],
          default: "other",
          description: 'What you will make. "video" also returns video_format, the beat order of the site\'s own short videos.',
        },
        collection: idOrUrl("Collection"),
        categories: { type: "array", items: { type: "integer" }, maxItems: 4 },
        max_artifacts: { type: "integer", minimum: 1, maximum: MAX_BRIEF_ARTIFACTS, default: 8 },
        max_facts: { type: "integer", minimum: 1, maximum: MAX_BRIEF_FACTS, default: 24 },
        locale: LOCALE_PROP,
      },
    },
    run: conceptBrief,
  },
  {
    name: "compare_artifacts",
    title: "Compare artifacts",
    description: "Side by side record of 2 to 6 artifacts: dates, places, categories they share and do not share, common collections, cited Library items.",
    inputSchema: {
      type: "object",
      properties: {
        ids_or_urls: { type: "array", items: { type: "string" }, minItems: 2, maxItems: 6 },
        locale: LOCALE_PROP,
      },
      required: ["ids_or_urls"],
    },
    run: compareArtifacts,
  },
];

export const SERVER_INSTRUCTIONS = `${SITE_NAME} (${siteUrl()}) is an online archive of Vietnamese cultural heritage: artifacts, antiques, statues, ceramics, architecture, paintings, documents and costumes across Vietnamese history, grouped into themed collections.
- When the user pastes a link of this site, call open_url with it.
- To find artifacts, call search_artifacts; call list_categories first when filtering by era, dynasty, religion, genre, region or color.
- To write something from the archive (story, game, script, lesson), call build_concept_brief first and use only its facts, following its usage_rules.
- For old books, research works and museums the archive draws on, call list_references / get_reference; to search inside the old books page by page, call search_book_pages; to check where artifacts come from, call search_sources.
- Artifact names and descriptions are Vietnamese: search with Vietnamese words (with accents), then answer in the user's language.
- All data is read-only and public. Always cite artifacts with their page link, as [name](url), and name the source: ${SITE_NAME}.`;
