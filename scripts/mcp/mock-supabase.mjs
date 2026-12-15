/**
 * A tiny stand-in for Supabase's REST API (PostgREST), enough for the public
 * reads of lib/serverArtifacts.ts: GET /rest/v1/{artifacts|collections|home_stats_v}
 * with offset/limit paging, and POST /rest/v1/rpc/search_book_pages. Filters are not evaluated: fixtures only hold
 * public rows. Used by scripts/mcp/check.mjs; never deployed.
 */

import http from "node:http";
import { buildData } from "./fixtures.mjs";

const fold = (t) => t.normalize("NFD").replace(/\p{M}/gu, "").replace(/đ/g, "d").toLowerCase();

/**
 * RPC search_book_pages, in the spirit of the SQL one: a page scores one point
 * per query word it contains. Off (404 PGRST202, as before the migration runs)
 * until setBooks(true).
 */
function searchBookPages(data, { queries = [], in_book = null, max_rows = 5 }) {
  const words = queries.flatMap((q) => fold(String(q)).split(/\s+/)).filter((w) => w.length > 2);
  return data.books.pages
    .filter((p) => in_book == null || p.book_id === in_book)
    .map((p) => ({ p, score: words.filter((w) => fold(p.content).includes(w)).length }))
    .filter((x) => x.score > 0)
    .sort((a, b) => b.score - a.score)
    .slice(0, Math.min(Math.max(max_rows, 1), 20))
    .map(({ p, score }) => ({ ...p, book_name: data.books.books.find((b) => b.id === p.book_id).name, score }));
}

export function startMockSupabase(port, total) {
  const data = buildData(total);
  let requests = 0;
  let books = false;
  const server = http.createServer((req, res) => {
    requests++;
    const url = new URL(req.url, "http://localhost");
    const table = url.pathname.replace(/^\/rest\/v1\//, "");
    const send = (status, body) => {
      res.writeHead(status, { "Content-Type": "application/json" });
      res.end(JSON.stringify(body));
    };
    if (req.method === "POST" && table === "rpc/search_book_pages") {
      if (!books) return send(404, { code: "PGRST202", message: "Could not find the function public.search_book_pages" });
      let body = "";
      req.on("data", (d) => (body += d));
      req.on("end", () => send(200, searchBookPages(data, JSON.parse(body || "{}"))));
      return;
    }
    if (req.method !== "GET") return send(405, { message: "read-only mock" });
    if (table === "home_stats_v") {
      const single = (req.headers.accept || "").includes("vnd.pgrst.object");
      return send(200, single ? data.homeStats : [data.homeStats]);
    }
    const rows = table === "artifacts" ? data.artifacts : table === "collections" ? data.collections : null;
    if (!rows) return send(404, { message: `unknown table ${table}` });
    const offset = Number(url.searchParams.get("offset") || 0);
    const limit = Number(url.searchParams.get("limit") || rows.length);
    send(200, rows.slice(offset, offset + limit));
  });
  return new Promise((resolve, reject) => {
    server.once("error", reject);
    server.listen(port, "127.0.0.1", () =>
      resolve({ server, data, requests: () => requests, setBooks: (on) => (books = on) }),
    );
  });
}

// Run alone: `node scripts/mcp/mock-supabase.mjs` (port 54329)
if (import.meta.url === `file://${process.argv[1]}`) {
  const port = Number(process.env.MOCK_PORT || 54329);
  await startMockSupabase(port, Number(process.env.MOCK_ARTIFACTS || 1200));
  console.log(`mock Supabase on http://127.0.0.1:${port}`);
}
