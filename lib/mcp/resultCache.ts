/**
 * Small per-instance cache of tool results. Agents often repeat the same call
 * (retries, several users asking the same thing, a prompt that calls
 * list_categories each time). A hit costs no search and no JSON building, so
 * repeated calls barely use CPU. Data changes at most once a day, so a short
 * TTL is safe; it is cleared with the instance anyway.
 */

const TTL_MS = 10 * 60_000;
const MAX_ENTRIES = 300;
// Large answers are not kept: they would crowd out the many small ones
const MAX_ENTRY_CHARS = 120_000;

type Entry = { at: number; text: string };
const store = new Map<string, Entry>();

/** Same arguments in any key order give the same key. */
export function cacheKey(name: string, args: Record<string, unknown>): string {
  return `${name}:${stable(args)}`;
}

function stable(v: unknown): string {
  if (Array.isArray(v)) return `[${v.map(stable).join(",")}]`;
  if (v && typeof v === "object") {
    return `{${Object.keys(v as object)
      .sort()
      .map((k) => `${JSON.stringify(k)}:${stable((v as Record<string, unknown>)[k])}`)
      .join(",")}}`;
  }
  return JSON.stringify(v ?? null);
}

export function getCached(key: string): string | undefined {
  const e = store.get(key);
  if (!e) return undefined;
  if (Date.now() - e.at > TTL_MS) {
    store.delete(key);
    return undefined;
  }
  // Refresh recency (Map keeps insertion order: oldest first)
  store.delete(key);
  store.set(key, e);
  return e.text;
}

export function setCached(key: string, text: string): void {
  if (text.length > MAX_ENTRY_CHARS) return;
  store.set(key, { at: Date.now(), text });
  while (store.size > MAX_ENTRIES) store.delete(store.keys().next().value!);
}
