#!/usr/bin/env node
/**
 * MCP check: builds the site against a fake Supabase (scripts/mcp/fixtures.mjs),
 * starts it, and tests /api/mcp end to end:
 *   1. contract: every method, tool, resource and prompt answers as documented;
 *      facts of build_concept_brief are copied word for word; errors are clean;
 *   2. limits: daily per-IP limit, per-instance limit, batch cap, body cap;
 *   3. budget: server CPU per tool call, compared with half of the Vercel Hobby
 *      Fluid Active CPU quota (0.5 x 4 h / month, rule of the project owner).
 *
 * Usage: npm run mcp:check            (build + all checks, ~1 minute)
 *        npm run mcp:check -- --no-build
 * Exit code 1 on any failure. Needs Linux (/proc) for the CPU part.
 * Never touches the real Supabase or Vercel: no secret is read.
 */

import { spawn, execFileSync } from "node:child_process";
import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { startMockSupabase } from "./mock-supabase.mjs";

const ROOT = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "../..");
const MOCK_PORT = 54329;
const APP_PORT = 3199;
const ARTIFACTS = 1200;
// Half the Hobby quota of Fluid Active CPU: 0.5 x 4 h = 7,200 s per month
const CPU_BUDGET_MS_MONTH = 0.5 * 4 * 3600 * 1000;
// A tool call must stay under this many ms of CPU on average (uncached).
// 20 ms -> 360,000 calls/month inside the budget.
const MAX_AVG_CPU_MS = 20;
const MAX_RESPONSE_BYTES = 100 * 1024;

const SITE = "https://ham-anh-cac.pages.dev";
const failures = [];
let passed = 0;
function check(name, ok, detail = "") {
  if (ok) passed++;
  else failures.push(`${name}${detail ? `: ${detail}` : ""}`);
  console.log(`${ok ? "  ok " : "  FAIL"} ${name}${!ok && detail ? ` (${detail})` : ""}`);
}

// --------------------------------------------------------------- process
const env = (extra) => ({
  ...process.env,
  SUPABASE_URL: `http://127.0.0.1:${MOCK_PORT}`,
  SUPABASE_PUBLISHABLE_KEY: "mock-key-not-a-secret",
  SITE_URL: SITE,
  NEXT_TELEMETRY_DISABLED: "1",
  ...extra,
});
const nextBin = path.join(ROOT, "node_modules/next/dist/bin/next");

async function startApp(extraEnv) {
  const child = spawn(process.execPath, [nextBin, "start", "-p", String(APP_PORT)], {
    cwd: ROOT,
    env: env(extraEnv),
    stdio: ["ignore", "pipe", "pipe"],
  });
  let log = "";
  child.stdout.on("data", (d) => (log += d));
  child.stderr.on("data", (d) => (log += d));
  for (let i = 0; i < 100; i++) {
    try {
      const r = await fetch(`http://127.0.0.1:${APP_PORT}/api/mcp`, { method: "OPTIONS" });
      if (r.status === 204) return { child, log: () => log };
    } catch {}
    await new Promise((r) => setTimeout(r, 200));
  }
  child.kill();
  throw new Error(`next start did not come up:\n${log}`);
}

async function stopApp(app) {
  app.child.kill("SIGTERM");
  await new Promise((r) => app.child.once("exit", r));
}

/** CPU ms used by a process and all its descendants (Linux /proc). */
function treeCpuMs(rootPid) {
  const tick = 1000 / Number(execFileSync("getconf", ["CLK_TCK"]).toString().trim() || 100);
  const stats = [];
  for (const d of fs.readdirSync("/proc")) {
    if (!/^\d+$/.test(d)) continue;
    try {
      const s = fs.readFileSync(`/proc/${d}/stat`, "utf8");
      const f = s.slice(s.lastIndexOf(")") + 2).split(" ");
      stats.push({ pid: Number(d), ppid: Number(f[1]), cpu: (Number(f[11]) + Number(f[12])) * tick });
    } catch {}
  }
  const inTree = new Set([rootPid]);
  let grew = true;
  while (grew) {
    grew = false;
    for (const p of stats) {
      if (!inTree.has(p.pid) && inTree.has(p.ppid)) {
        inTree.add(p.pid);
        grew = true;
      }
    }
  }
  return stats.filter((p) => inTree.has(p.pid)).reduce((n, p) => n + p.cpu, 0);
}

// ------------------------------------------------------------------- rpc
let ipCounter = 0;
const freshIp = () => `10.0.${Math.floor(++ipCounter / 250)}.${ipCounter % 250}`;

async function post(body, ip = freshIp()) {
  const r = await fetch(`http://127.0.0.1:${APP_PORT}/api/mcp`, {
    method: "POST",
    headers: { "content-type": "application/json", accept: "application/json, text/event-stream", "x-real-ip": ip },
    body: typeof body === "string" ? body : JSON.stringify(body),
  });
  const text = await r.text();
  return { status: r.status, text, json: text ? JSON.parse(text) : null };
}
let rpcId = 0;
const rpc = (method, params, ip) => post({ jsonrpc: "2.0", id: ++rpcId, method, params }, ip);

async function tool(name, args = {}, ip) {
  const r = await rpc("tools/call", { name, arguments: args }, ip);
  const res = r.json?.result;
  const text = res?.content?.[0]?.text ?? "";
  let data = null;
  try {
    data = JSON.parse(text);
  } catch {}
  return { ...r, isError: res?.isError === true, data, raw: text };
}

// ---------------------------------------------------------------- checks
async function contract(mock) {
  const fixtures = mock.data;
  console.log("\n1. Contract");
  const init = await rpc("initialize", { protocolVersion: "2025-06-18", capabilities: {}, clientInfo: { name: "check", version: "1" } });
  const ir = init.json?.result;
  check("initialize echoes the protocol version", ir?.protocolVersion === "2025-06-18");
  check("initialize offers tools, resources and prompts", !!(ir?.capabilities?.tools && ir?.capabilities?.resources && ir?.capabilities?.prompts));
  check("initialize has instructions", typeof ir?.instructions === "string" && ir.instructions.includes("build_concept_brief"));

  const list = (await rpc("tools/list")).json?.result?.tools || [];
  const names = list.map((t) => t.name);
  const expected = [
    "open_url", "search_artifacts", "get_artifact", "list_collections", "get_collection", "list_categories",
    "get_map_artifacts", "get_site_stats", "list_references", "get_reference", "search_sources",
    "search_book_pages", "build_concept_brief", "compare_artifacts",
  ];
  check("tools/list has the 14 tools", expected.every((n) => names.includes(n)) && names.length === expected.length, names.join(","));
  check("every tool is read-only and has a schema", list.every((t) => t.annotations?.readOnlyHint === true && t.annotations?.destructiveHint === false && t.inputSchema?.type === "object"));

  // One call per tool with typical arguments: no error, bounded size
  const calls = [
    ["open_url", { url: `${SITE}/vi/artifact/9001` }],
    ["search_artifacts", { query: "rồng", limit: 10 }],
    ["get_artifact", { id_or_url: "9002" }],
    ["list_collections", {}],
    ["get_collection", { id_or_url: "501", limit: 50 }],
    ["list_categories", { locale: "fr" }],
    ["get_map_artifacts", { limit: 200 }],
    ["get_site_stats", {}],
    ["list_references", { limit: 50 }],
    ["get_reference", { id: "book-rituel-funeraire", limit: 50 }],
    ["search_sources", {}],
    ["search_book_pages", { queries: ["rites funéraires", "tang lễ"] }],
    ["build_concept_brief", { topic: "rồng thời Lý", max_artifacts: 12, max_facts: 40 }],
    ["compare_artifacts", { ids_or_urls: ["9001", "9002", "9003", "9004", "8000", "7999"] }],
  ];
  const results = {};
  for (const [name, args] of calls) {
    const r = await tool(name, args);
    results[name] = r;
    check(`${name} answers`, r.status === 200 && !r.isError && r.data !== null, r.raw.slice(0, 160));
    check(`${name} stays under ${MAX_RESPONSE_BYTES / 1024} KB`, r.text.length < MAX_RESPONSE_BYTES, `${r.text.length} bytes`);
  }

  // References = the Library page (/references)
  const lib = results.list_references.data;
  check("list_references returns the 39 Library items", lib?.total === 39, String(lib?.total));
  const item = (id) => lib?.items?.find((x) => x.id === id);
  check("archive.org viewer pages count for the book (/page/n12)", item("book-symboles-emblemes-culte")?.citing_artifact_count >= 1);
  check("facebook profile.php?id= sources match their fanpage", item("fanpage-dai-viet-than-thoai")?.citing_artifact_count === 1);
  check("a site root (thivien.net) matches its pages", item("resource-thi-vien")?.citing_artifact_count >= 1);
  const ri = results.get_reference.data;
  check("get_reference lists citing artifacts", ri?.citing_artifacts?.some((a) => a.id === "9002"));
  const fr = await tool("list_references", { kind: "book", language: "fr" });
  check("list_references filters kind + language", fr.data?.total === 7 && fr.data.items.every((x) => x.kind === "book" && x.languages.includes("fr")), String(fr.data?.total));
  const q = await tool("list_references", { query: "dumoutier" });
  check("list_references searches author without accents", q.data?.total === 2, String(q.data?.total));
  const book = (id) => tool("get_reference", { id });
  const oger = await book("book-technique-peuple-annamite");
  check("a book links to the collection holding its pages", oger.data?.collections?.some((c) => c.id === "508"));
  const aoMu = await book("book-ngan-nam-ao-mu");
  check("a book named in an artifact's text counts as cited", aoMu.data?.citing_artifacts?.some((a) => a.id === "9004"));
  const refs = await tool("open_url", { url: `${SITE}/fr/references` });
  check("open_url reads the Library page", refs.data?.page_type === "references" && refs.data?.references_url === `${SITE}/references`);
  const page = await tool("open_url", { url: `${SITE}/artifact/9001` });
  check("open_url reads a static-site link (no language prefix)", page.data?.id === "9001" || page.raw.includes(`"${SITE}/artifact/9001"`));
  const found = await tool("search_artifacts", { query: "rồng", limit: 1 });
  check("links point at the static site, without /vi", found.raw.includes(`"${SITE}/artifact/`) && !found.raw.includes(`${SITE}/vi/`));

  // Sources
  const ss = await tool("search_sources", { domain_or_url: "archive.org" });
  const ssIds = (ss.data?.items || []).map((a) => a.id);
  check("search_sources by site finds its artifacts", ssIds.includes("9001") && ssIds.includes("9002"));
  check("search_sources names the Library items of the site", (ss.data?.references || []).length === 2);
  const one = await tool("search_sources", { domain_or_url: "https://archive.org/details/lerituelfunerair00dumo" });
  check("search_sources by page link is exact", one.data?.artifact_count === 1 && one.data.items[0].id === "9002", JSON.stringify(one.data?.items?.map((a) => a.id)));

  // Book pages (tables of supabase/migrations/20261210000000_books.sql)
  check("search_book_pages before the migration: available=false, no error", results.search_book_pages.data?.available === false);
  mock.setBooks(true);
  const bp = await tool("search_book_pages", { queries: ["rites funéraires", "tang lễ"], limit: 5 });
  const pages = bp.data?.pages || [];
  check("search_book_pages finds French and Vietnamese pages", bp.data?.available === true && pages.length === 2, JSON.stringify(pages.map((p) => p.book)));
  check("book pages carry image, label and quote_ok", pages.every((p) => p.image_url && p.page_label && typeof p.quote_ok === "boolean"));
  check("a book page is tied to its reference", pages.some((p) => p.reference_id === "book-rituel-funeraire"));
  const reviewOnly = await tool("search_book_pages", { queries: ["cercueil"] });
  check("unchecked OCR is flagged (quote_ok false)", reviewOnly.data?.pages?.[0]?.quote_ok === false);
  const noQ = await tool("search_book_pages", { queries: [] });
  check("search_book_pages without queries -> tool error", noQ.isError);

  // Concept brief: facts are verbatim and tied to the right artifact
  const brief = results.build_concept_brief.data;
  const byId = new Map(fixtures.artifacts.map((a) => [String(a.id), a]));
  const verbatim = (brief?.facts || []).every((f) => {
    const a = byId.get(f.artifact_id);
    return a && `${a.short_description}\n${a.description}`.includes(f.text) && f.url === `${SITE}/artifact/${f.artifact_id}`;
  });
  check("concept brief: every fact is copied word for word from its artifact", verbatim && brief.facts.length > 0, `${brief?.facts?.length} facts`);
  check("concept brief: caps respected", brief?.artifacts?.length <= 12 && brief?.facts?.length <= 40);
  check("concept brief: best artifact first", brief?.artifacts?.[0]?.id === "9001");
  const vid = await tool("build_concept_brief", { topic: "rồng", purpose: "video" });
  check("purpose video returns the series format", Array.isArray(vid.data?.video_format) && vid.data.video_format.length === 7);
  const badPurpose = await tool("build_concept_brief", { topic: "rồng", purpose: "spam" });
  check("unknown purpose -> tool error", badPurpose.isError);
  check("concept brief: usage rules included", Array.isArray(brief?.usage_rules) && brief.usage_rules.length >= 4);
  check("concept brief: cited Library item listed", brief?.references?.some((x) => x.id === "book-symboles-emblemes-culte" && x.cited_by.includes("9001")));
  const byCol = await tool("build_concept_brief", { collection: `${SITE}/vi/collection/502` });
  check("concept brief from a collection link", byCol.data?.selection === "collection" && byCol.data.artifacts.some((a) => a.id === "9002"));
  const none = await tool("build_concept_brief", { topic: "zzqx không tồn tại" });
  check("concept brief with no match warns instead of inventing", none.data?.artifacts?.length === 0 && none.data?.warnings?.length > 0);

  // Errors
  const bad = await tool("build_concept_brief", {});
  check("missing input -> tool error for the agent", bad.isError && bad.raw.includes("topic"));
  const unk = await rpc("tools/call", { name: "drop_table", arguments: {} });
  check("unknown tool -> JSON-RPC -32602", unk.json?.error?.code === -32602);
  const cmp = await tool("compare_artifacts", { ids_or_urls: ["9001"] });
  check("compare_artifacts needs 2+ ids", cmp.isError);
  const missingLib = await tool("get_reference", { id: "../../etc/passwd" });
  check("unknown Library id -> tool error", missingLib.isError);

  // Resources
  const tl = (await rpc("resources/templates/list")).json?.result?.resourceTemplates || [];
  check("3 resource templates", tl.length === 3 && tl.some((t) => t.uriTemplate === "hac://reference/{id}"));
  const rl = (await rpc("resources/list")).json?.result?.resources || [];
  check("static resources include the Library", rl.some((r) => r.uri === "hac://references"));
  const rr = await rpc("resources/read", { uri: "hac://artifact/9001" });
  check("hac://artifact/{id} reads the record", JSON.parse(rr.json?.result?.contents?.[0]?.text || "{}").id === "9001");
  const rlib = await rpc("resources/read", { uri: "hac://references" });
  const rref = await rpc("resources/read", { uri: "hac://reference/book-bavh" });
  check("hac://reference/{id} reads one reference", JSON.parse(rref.json?.result?.contents?.[0]?.text || "{}").id === "book-bavh");
  check("hac://references lists every item", (rlib.json?.result?.contents?.[0]?.text.match(/\n(fanpage|museum|group|resource|book)-/g) || []).length === 39);
  const rbad = await rpc("resources/read", { uri: "hac://artifact/../../x" });
  check("bad resource uri -> -32002", rbad.json?.error?.code === -32002);

  // Prompts
  const pl = (await rpc("prompts/list")).json?.result?.prompts || [];
  check("5 prompts", pl.length === 5, pl.map((p) => p.name).join(","));
  const pg = await rpc("prompts/get", { name: "create_culture_game", arguments: { topic: "tứ linh" } });
  check("prompts/get builds the message", pg.json?.result?.messages?.[0]?.content?.text?.includes("build_concept_brief"));
  const pm = await rpc("prompts/get", { name: "research_topic", arguments: {} });
  check("prompts/get without required argument -> error", pm.json?.error?.code === -32602);

  // Transport
  const get = await fetch(`http://127.0.0.1:${APP_PORT}/api/mcp`);
  check("GET -> 405", get.status === 405);
  const big = await post("x".repeat(70 * 1024));
  check("body over 64 KB -> 413", big.status === 413);
  const batch = await post(Array.from({ length: 6 }, (_, i) => ({ jsonrpc: "2.0", id: i, method: "tools/call", params: { name: "get_site_stats", arguments: {} } })));
  check("more than 5 tool calls in a batch -> 400", batch.status === 400);
  const okBatch = await post([{ jsonrpc: "2.0", id: 1, method: "ping" }, { jsonrpc: "2.0", id: 2, method: "tools/list" }]);
  check("small batch answers", Array.isArray(okBatch.json) && okBatch.json.length === 2);
}

async function limits() {
  console.log("\n2. Limits (server started with MCP_IP_PER_DAY=30, MCP_INSTANCE_PER_MINUTE=200)");
  const ip = "192.0.2.7";
  let firstLimited = 0;
  for (let i = 1; i <= 31; i++) {
    const r = await tool("get_site_stats", {}, ip);
    if (r.status === 429 && !firstLimited) firstLimited = i;
  }
  const last = await tool("get_site_stats", {}, ip);
  check("31st call of the day from one address is refused", firstLimited === 31, `first 429 at ${firstLimited}`);
  check("daily refusal says to come back tomorrow", (last.json?.error?.message || "").includes("tomorrow"));
  // Instance ceiling: many addresses together. Calls already made this minute count too.
  let refused = 0;
  for (let i = 0; i < 220; i++) if ((await tool("get_site_stats", {})).status === 429) refused++;
  check("per-instance ceiling refuses the flood", refused > 0, `${refused} refused`);
  const listing = await rpc("tools/list");
  check("listing stays free when limited", Array.isArray(listing.json?.result?.tools));
}

async function budget(app) {
  console.log("\n3. CPU budget (limits lifted for this run)");
  const pid = app.child.pid;
  // Cold: first data load + index builds
  let t0 = treeCpuMs(pid);
  await tool("build_concept_brief", { topic: "khởi động" });
  const cold = treeCpuMs(pid) - t0;

  const words = ["rồng", "phượng", "gốm", "men lam", "bình", "tượng", "chuông", "ấn", "bia", "sắc phong", "áo", "mũ", "kiếm", "đỉnh", "hoa sen", "mây", "lân", "rùa", "hạc", "trống"];
  const gen = {
    search_artifacts: (i) => ({ query: words[i % words.length], page: 1 + (i % 3), limit: 20 }),
    get_artifact: (i) => ({ id_or_url: String(8000 - i) }),
    get_collection: (i) => ({ id_or_url: String(501 + (i % 8)), page: 1 + (i % 2) }),
    list_references: (i) => ({ query: ["dumoutier", "giran", "huế", "", "phong tục"][i % 5], page: 1 + (i % 2) }),
    get_reference: (i) => ({ id: ["book-rituel-funeraire", "fanpage-hoa-van-dai-viet", "resource-thi-vien", "museum-quai-branly"][i % 4], limit: 1 + i }),
    search_sources: (i) => ({ domain_or_url: ["archive.org", "znews.vn", "facebook.com", "commons.wikimedia.org"][i % 4], limit: 1 + i }),
    build_concept_brief: (i) => ({ topic: `${words[i % words.length]} ${words[(i * 7) % words.length]}`, max_facts: 10 + i }),
    search_book_pages: (i) => ({ queries: [words[i % words.length], "rites"], limit: 1 + (i % 5) }),
    compare_artifacts: (i) => ({ ids_or_urls: [String(8000 - i), String(7000 - i), String(6000 - i)] }),
    get_map_artifacts: (i) => ({ limit: 10 + i }),
  };
  const N = 30;
  const rows = [];
  let total = 0;
  let count = 0;
  for (const [name, f] of Object.entries(gen)) {
    t0 = treeCpuMs(pid);
    for (let i = 0; i < N; i++) {
      const r = await tool(name, f(i));
      if (r.status !== 200 || r.isError) check(`${name} #${i} answers`, false, r.raw.slice(0, 120));
    }
    const ms = (treeCpuMs(pid) - t0) / N;
    rows.push([name, ms]);
    total += ms * N;
    count += N;
  }
  // Cached: the same call again
  t0 = treeCpuMs(pid);
  for (let i = 0; i < N; i++) await tool("build_concept_brief", { topic: "rồng mây", max_facts: 10 });
  const cached = (treeCpuMs(pid) - t0) / N;

  const avg = total / count;
  for (const [name, ms] of rows) console.log(`     ${name.padEnd(20)} ${ms.toFixed(1).padStart(6)} ms CPU / call`);
  console.log(`     ${"(repeated call)".padEnd(20)} ${cached.toFixed(1).padStart(6)} ms CPU / call`);
  console.log(`     ${"cold start".padEnd(20)} ${cold.toFixed(0).padStart(6)} ms CPU once per instance`);
  const perMonth = Math.floor(CPU_BUDGET_MS_MONTH / avg);
  console.log(`     average ${avg.toFixed(1)} ms -> about ${perMonth.toLocaleString("en")} calls/month fit in half the Hobby CPU quota (7,200 s)`);
  check(`average CPU per call <= ${MAX_AVG_CPU_MS} ms`, avg <= MAX_AVG_CPU_MS, `${avg.toFixed(1)} ms`);
  check("repeated calls are cheaper than fresh ones", cached < avg);
  return { avg, cached, cold, perMonth, rows };
}

function docsInSync() {
  console.log("\n0. Docs and skills in sync");
  const read = (p) => fs.readFileSync(path.join(ROOT, p), "utf8");
  const tools = [...read("lib/mcp/tools.ts").matchAll(/^ {4}name: "([a-z_]+)",$/gm)].map((m) => m[1]);
  check("tools.ts declares 14 tools", tools.length === 14, tools.join(","));
  const section = read("components/homepage/McpSection.tsx");
  const llms = read("site/llms.ts");
  const readme = read("README.md");
  for (const t of tools) {
    check(`${t}: home page list, llms.txt, README`, section.includes(`"${t}"`) && llms.includes(`\\\`${t}\\\``) && readme.includes(`\`${t}\``));
  }
  for (const loc of ["vi", "en", "fr", "zh", "ja", "ko"]) {
    const msgs = JSON.parse(read(`lib/messages/${loc}.json`));
    const miss = tools.filter((t) => !msgs[`mcp_tool_${t}`]);
    check(`messages/${loc}.json describes every tool`, miss.length === 0, miss.join(","));
  }
  const skill = read(".claude/skills/hac-mcp/SKILL.md");
  for (const dir of [".agents", ".qwen"]) {
    const p = `${dir}/skills/hac-mcp/SKILL.md`;
    check(`${p} is the same as .claude's`, fs.existsSync(path.join(ROOT, p)) && read(p) === skill);
  }
}

// ------------------------------------------------------------------ main
const noBuild = process.argv.includes("--no-build");
const mock = await startMockSupabase(MOCK_PORT, ARTIFACTS);
// Data cached by an earlier run (real or fake) must not leak into this one
fs.rmSync(path.join(ROOT, ".next/cache/fetch-cache"), { recursive: true, force: true });
let report;
try {
  docsInSync();
  if (!noBuild) {
    console.log("\nBuilding against the fake Supabase...");
    // Async: the fake Supabase runs in this process and must keep answering
    const code = await new Promise((resolve) =>
      spawn(process.execPath, [nextBin, "build"], { cwd: ROOT, env: env(), stdio: "inherit" }).once("exit", resolve),
    );
    if (code !== 0) throw new Error(`next build failed (exit ${code})`);
  }
  let app = await startApp({ MCP_IP_PER_DAY: "100000", MCP_INSTANCE_PER_MINUTE: "100000" });
  try {
    mock.setBooks(false);
    await contract(mock);
  } finally {
    await stopApp(app);
  }
  app = await startApp({ MCP_IP_PER_DAY: "30", MCP_INSTANCE_PER_MINUTE: "200" });
  try {
    await limits();
  } finally {
    await stopApp(app);
  }
  mock.setBooks(true);
  app = await startApp({ MCP_IP_PER_MINUTE: "100000", MCP_IP_PER_DAY: "100000", MCP_INSTANCE_PER_MINUTE: "100000" });
  try {
    report = await budget(app);
  } finally {
    await stopApp(app);
  }
} finally {
  mock.server.close();
}

console.log(`\n${passed} passed, ${failures.length} failed`);
if (process.env.GITHUB_STEP_SUMMARY && report) {
  const lines = [
    "### MCP check",
    `${passed} passed, ${failures.length} failed`,
    "",
    "| tool | CPU ms / call |",
    "| --- | ---: |",
    ...report.rows.map(([n, ms]) => `| ${n} | ${ms.toFixed(1)} |`),
    `| repeated call (cache) | ${report.cached.toFixed(1)} |`,
    "",
    `Average ${report.avg.toFixed(1)} ms, about ${report.perMonth.toLocaleString("en")} calls/month inside half the Hobby CPU quota. Cold start ${report.cold.toFixed(0)} ms once per instance.`,
  ];
  fs.appendFileSync(process.env.GITHUB_STEP_SUMMARY, lines.join("\n") + "\n");
}
if (failures.length) {
  console.log("\nFailures:\n- " + failures.join("\n- "));
  process.exit(1);
}
