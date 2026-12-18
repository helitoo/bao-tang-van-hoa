import type { Artifact, SearchIndexPayload } from "@/contexts/artifact";
import { artifactKeywords } from "@/lib/searchKeywords";

/**
 * Browser copy of /api/search-index, used by /search, /saved and the random
 * button so they never call a server function. Tiers, cheapest first:
 *   1. memory: shared by every page of this tab (client navigations)
 *   2. sessionStorage: the last data version this tab checked, trusted for
 *      CHECK_EVERY_MS so a tab asks /api/data-version at most that often
 *   3. IndexedDB: the whole index, keyed by its version, kept across visits
 *   4. CDN: both routes are static ISR, refreshed by the admin Publish
 * The stored copy is labelled with the version INSIDE the index payload, so a
 * stale index served during revalidation is never stored as the new version.
 */

const DB_NAME = "ham-anh-cac";
const STORE = "kv";
const INDEX_KEY = "search-index";
const SESSION_KEY = "search-index-version";
const CHECK_EVERY_MS = 10 * 60 * 1000;

let memory: { version: string; artifacts: Artifact[] } | null = null;
let loading: Promise<Artifact[]> | null = null;

function idb<T>(mode: IDBTransactionMode, run: (s: IDBObjectStore) => IDBRequest): Promise<T> {
  return new Promise((resolve, reject) => {
    const open = indexedDB.open(DB_NAME, 1);
    open.onupgradeneeded = () => open.result.createObjectStore(STORE);
    open.onerror = () => reject(open.error);
    open.onsuccess = () => {
      const db = open.result;
      const tx = db.transaction(STORE, mode);
      const req = run(tx.objectStore(STORE));
      tx.oncomplete = () => {
        db.close();
        resolve(req.result as T);
      };
      tx.onerror = tx.onabort = () => {
        db.close();
        reject(tx.error);
      };
    };
  });
}

// Private mode or a full quota: IndexedDB fails, the index then lives in memory only
const readStored = () =>
  idb<SearchIndexPayload | undefined>("readonly", (s) => s.get(INDEX_KEY)).catch(() => undefined);

function sessionVersion(): string | null {
  try {
    const v = JSON.parse(sessionStorage.getItem(SESSION_KEY) || "null");
    if (v && Date.now() - v.checkedAt < CHECK_EVERY_MS) return v.version;
  } catch {}
  return null;
}

function rememberVersion(version: string | null) {
  try {
    if (version) sessionStorage.setItem(SESSION_KEY, JSON.stringify({ version, checkedAt: Date.now() }));
    else sessionStorage.removeItem(SESSION_KEY);
  } catch {}
}

function adopt(payload: SearchIndexPayload): Artifact[] {
  // shortcut: search only reads the IndexArtifact fields, so the rest stay undefined;
  // widen lib/search.ts to IndexArtifact if it ever reads another field.
  const artifacts = payload.artifacts as Artifact[];
  for (const a of artifacts) {
    const text = payload.keywords[a.id];
    if (text) artifactKeywords.set(a, text);
  }
  memory = { version: payload.version, artifacts };
  return artifacts;
}

async function load(): Promise<Artifact[]> {
  const stored = await readStored();
  let wanted = sessionVersion();
  if (!wanted) {
    wanted = await fetch("/api/data-version")
      .then((r) => (r.ok ? r.json() : null))
      .then((j: { version?: string } | null) => j?.version || null)
      .catch(() => null);
    rememberVersion(wanted);
  }
  // Version unknown (offline, error): an older copy beats no search at all
  if (stored && (!wanted || stored.version === wanted)) return adopt(stored);

  const res = await fetch("/api/search-index").catch(() => null);
  if (!res?.ok) {
    if (stored) return adopt(stored);
    throw new Error(`search index: ${res?.status ?? "network error"}`);
  }
  const fresh = (await res.json()) as SearchIndexPayload;
  idb("readwrite", (s) => s.put(fresh, INDEX_KEY)).catch(() => {});
  // Stale index (still revalidating on the CDN): check the version again next time
  if (fresh.version !== wanted) rememberVersion(null);
  return adopt(fresh);
}

/** The full index, downloading it only when no current copy is stored. */
export function loadIndex(): Promise<Artifact[]> {
  if (memory) return Promise.resolve(memory.artifacts);
  loading ??= load().catch((err) => {
    loading = null; // let the next caller retry
    throw err;
  });
  return loading;
}

/**
 * The index only if it is already here (memory, or IndexedDB matching the
 * version this tab checked recently): never downloads it. For the random
 * button, which should not cost every home page visitor ~250 KB.
 */
export async function peekIndex(): Promise<Artifact[] | null> {
  if (memory) return memory.artifacts;
  const wanted = sessionVersion();
  if (!wanted) return null;
  const stored = await readStored();
  return stored && stored.version === wanted ? adopt(stored) : null;
}
