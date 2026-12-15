/**
 * Where artifacts come from: an index of the http(s) links each artifact
 * cites (Artifact.sources), keyed by a normalized "host/path" so that
 *   - a reference (lib/references.ts) finds the artifacts that cite it,
 *   - an agent can list the source sites of the archive, or the artifacts
 *     taken from one site (search_sources).
 *
 * Pure computation over the cached artifact list: no request to Supabase or
 * to the cited sites. Built once per artifact array (WeakMap), so it costs one
 * pass after each data refresh, then lookups are cheap.
 */

import type { Artifact } from "@/contexts/artifact";
import { REFERENCES, type Reference } from "@/lib/references";

/** "https://www.Facebook.com/HoaVan/posts/1?x=y" -> "facebook.com/hoavan/posts/1" */
export function sourceKey(raw: string): string | null {
  let url: URL;
  try {
    url = new URL(raw.trim());
  } catch {
    return null;
  }
  if (url.protocol !== "http:" && url.protocol !== "https:") return null;
  const host = url.hostname.toLowerCase().replace(/^(www|m|mobile|web)\./, "");
  let path = decodeSafe(url.pathname).toLowerCase().replace(/\/+$/, "");
  // Pages whose identity is in the query string
  const id = url.searchParams.get("id");
  if (path.endsWith("/profile.php") && id) path += `?id=${id}`;
  // archive.org viewer suffixes ("/mode/1up", "/page/n5") are the same book
  if (host === "archive.org") path = path.replace(/^(\/details\/[^/]+).*$/, "$1");
  return host + path;
}

function decodeSafe(s: string): string {
  try {
    return decodeURIComponent(s);
  } catch {
    return s;
  }
}

/** Registrable-ish domain used for grouping: "hvdic.thivien.net" stays, "www." dropped. */
export function sourceHost(key: string): string {
  const slash = key.indexOf("/");
  return slash === -1 ? key : key.slice(0, slash);
}

/** True when `key` is `prefix` or a page under it. */
export function keyUnder(key: string, prefix: string): boolean {
  if (!key.startsWith(prefix)) return false;
  const next = key.charAt(prefix.length);
  return next === "" || next === "/" || next === "?";
}

export type SourceIndex = {
  /** host -> ids of artifacts citing a page of that host (newest first) */
  byHost: Map<string, string[]>;
  /** artifact id -> normalized keys of its sources */
  keysById: Map<string, string[]>;
  /** reference id -> ids of artifacts citing it (source link, or book title in the text) */
  byReference: Map<string, string[]>;
  /** artifact id -> reference ids it cites */
  referencesByArtifact: Map<string, string[]>;
};

const referenceKeys: { item: Reference; key: string }[] = REFERENCES.flatMap((item) => {
  const key = item.url ? sourceKey(item.url) : null;
  // A site root ("thivien.net") counts for every page of that site
  return key ? [{ item, key }] : [];
});

/**
 * Books are also cited by title in the text ("theo Ngàn năm áo mũ...") and
 * their scanned pages sit in collections named after them. Short titles
 * would match too much, so only titles of 10+ characters count.
 */
const bookTitles = REFERENCES.filter((item) => item.kind === "book").map((item) => ({
  item,
  titles: [item.title.split(" (")[0], item.title_vi]
    .filter((t): t is string => !!t && t.length >= 10)
    .map((t) => t.normalize("NFC").toLowerCase()),
}));

/** Books of the Library whose title the text names. */
export function booksNamedIn(text: string): Reference[] {
  const t = text.normalize("NFC").toLowerCase();
  return bookTitles.filter(({ titles }) => titles.some((x) => t.includes(x))).map(({ item }) => item);
}

const cache = new WeakMap<Artifact[], SourceIndex>();
const idMaps = new WeakMap<Artifact[], Map<string, Artifact>>();

/**
 * id -> artifact for the list returned by fetchArtifactsServer(). Use it
 * instead of calling getArtifactByIdServer() in a loop: in a route handler
 * every fetchArtifactsServer() call reads the whole list from the Data Cache
 * again (React cache() does not dedupe there), about 12 ms of CPU each.
 */
export function artifactById(artifacts: Artifact[]): Map<string, Artifact> {
  let m = idMaps.get(artifacts);
  if (!m) {
    m = new Map(artifacts.map((a) => [a.id, a]));
    idMaps.set(artifacts, m);
  }
  return m;
}

export function getSourceIndex(artifacts: Artifact[]): SourceIndex {
  const hit = cache.get(artifacts);
  if (hit) return hit;

  const byHost = new Map<string, string[]>();
  const keysById = new Map<string, string[]>();
  const byReference = new Map<string, string[]>();
  const referencesByArtifact = new Map<string, string[]>();

  for (const a of artifacts) {
    const keys = Array.from(new Set((a.sources || []).map(sourceKey).filter((k): k is string => !!k)));
    if (keys.length > 0) keysById.set(a.id, keys);
    for (const host of new Set(keys.map(sourceHost))) {
      const list = byHost.get(host);
      if (list) list.push(a.id);
      else byHost.set(host, [a.id]);
    }
    const cited = new Set<string>();
    for (const { item, key } of referenceKeys) if (keys.some((k) => keyUnder(k, key))) cited.add(item.id);
    const text = [a.author, a.short_description, a.description, ...(a.sources || [])].join("\n");
    for (const book of booksNamedIn(text)) cited.add(book.id);
    for (const id of cited) {
      const list = byReference.get(id);
      if (list) list.push(a.id);
      else byReference.set(id, [a.id]);
    }
    if (cited.size > 0) referencesByArtifact.set(a.id, Array.from(cited));
  }

  const index = { byHost, keysById, byReference, referencesByArtifact };
  cache.set(artifacts, index);
  return index;
}

/** Library items whose site is this host (to label a source domain). */
export function referencesOfHost(host: string): Reference[] {
  return referenceKeys.filter(({ key }) => sourceHost(key) === host).map(({ item }) => item);
}
