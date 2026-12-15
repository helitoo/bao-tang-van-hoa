/**
 * Minimal MCP server over Streamable HTTP, stateless, JSON responses only.
 *
 * The transport allows a server to answer each POSTed JSON-RPC request with
 * a plain application/json body (no SSE stream, no session id). That is all a
 * read-only lookup server needs, so no SDK: one POST = one (or a batch of)
 * JSON-RPC message(s) = one JSON answer. GET (server-initiated stream) and
 * DELETE (session end) are answered 405, as the spec allows.
 *
 * Spec: https://modelcontextprotocol.io/specification (lifecycle, tools,
 * resources, transports).
 */

import { categoryList, cleanText, colorList } from "@/lib/filterValidation";
import { REFERENCES } from "@/lib/references";
import { DAY, MINUTE, clientIp, createRateLimiter, createWindowCounter } from "@/lib/rateLimit";
import { PROMPTS, PROMPT_BY_NAME } from "./prompts";
import { cacheKey, getCached, setCached } from "./resultCache";
import { SERVER_INSTRUCTIONS, SITE_NAME, TOOLS, ToolError } from "./tools";

/** Newest first; a client asking for one of these gets it echoed back. */
const PROTOCOL_VERSIONS = ["2025-11-25", "2025-06-18", "2025-03-26", "2024-11-05"];
const SERVER_INFO = { name: "ham-anh-cac", title: SITE_NAME, version: "1.1.0" };
const MAX_BODY_BYTES = 64 * 1024;

type JsonRpcId = string | number | null;
type JsonRpcMessage = { jsonrpc?: string; id?: JsonRpcId; method?: string; params?: Record<string, unknown> };
type JsonRpcResponse =
  | { jsonrpc: "2.0"; id: JsonRpcId; result: unknown }
  | { jsonrpc: "2.0"; id: JsonRpcId; error: { code: number; message: string } };

class RpcError extends Error {
  constructor(
    public code: number,
    message: string,
  ) {
    super(message);
  }
}

const envInt = (name: string, fallback: number) => {
  const n = parseInt(process.env[name] || "", 10);
  return Number.isFinite(n) && n > 0 ? n : fallback;
};

// Counts tool calls and resource reads (listing is free). Per IP: a burst
// limit and a daily one. Per instance (all IPs together): a ceiling that keeps
// a flood from many addresses from burning the CPU quota. These live in the
// instance's memory, so they bound each instance, not the whole deployment.
const takeBurst = createRateLimiter(
  [{ windowMs: MINUTE, max: envInt("MCP_IP_PER_MINUTE", 60) }],
  [{ windowMs: MINUTE, max: envInt("MCP_INSTANCE_PER_MINUTE", 600) }],
);
const takeDaily = createWindowCounter(DAY, envInt("MCP_IP_PER_DAY", 1500));

/** Throws the JSON-RPC rate-limit error when a call is over a limit. */
function checkRateLimit(ip: string) {
  if (!takeBurst(ip)) throw new RpcError(-32000, "Rate limited: too many calls, wait a minute.");
  if (!takeDaily(ip)) throw new RpcError(-32000, "Rate limited: daily limit for this address reached, try again tomorrow.");
}

// Tool calls inside one batch request
const MAX_CALLS_PER_BATCH = 5;

const RESOURCES = [
  {
    uri: "hac://guide",
    name: "guide",
    title: `How to use ${SITE_NAME}`,
    mimeType: "text/markdown",
    read: () => SERVER_INSTRUCTIONS,
  },
  {
    uri: "hac://categories",
    name: "categories",
    title: "Category ids and preset colors",
    mimeType: "text/markdown",
    read: () => `# Categories (id=Vietnamese name)\n\n${categoryList()}\n\n# Preset colors\n\n${colorList()}\n`,
  },
  {
    uri: "hac://references",
    name: "references",
    title: "The Library: research books, museums and sources",
    mimeType: "text/markdown",
    read: () =>
      `# Library of ${SITE_NAME}\n\nid | kind | title | author | year | languages | url\n--- | --- | --- | --- | --- | --- | ---\n` +
      REFERENCES.map((x) =>
        [x.id, x.kind, x.title_vi ? `${x.title} (${x.title_vi})` : x.title, x.author || "", x.year || "", x.languages.join(","), x.url || ""].join(" | "),
      ).join("\n") +
      "\n",
  },
];

/** Parameterized resources: read through the matching tool, as JSON. */
const RESOURCE_TEMPLATES = [
  {
    uriTemplate: "hac://artifact/{id}",
    name: "artifact",
    title: "An artifact record",
    mimeType: "application/json",
    tool: "get_artifact",
    arg: "id_or_url",
  },
  {
    uriTemplate: "hac://collection/{id}",
    name: "collection",
    title: "A collection and its artifacts",
    mimeType: "application/json",
    tool: "get_collection",
    arg: "id_or_url",
  },
  {
    uriTemplate: "hac://reference/{id}",
    name: "reference",
    title: "A Library item and the artifacts citing it",
    mimeType: "application/json",
    tool: "get_reference",
    arg: "id",
  },
];

const TOOL_BY_NAME = new Map(TOOLS.map((t) => [t.name, t]));

/** Runs a tool (or answers from the result cache); throws ToolError on bad input. */
async function runTool(name: string, args: Record<string, unknown>): Promise<string> {
  const tool = TOOL_BY_NAME.get(name);
  if (!tool) throw new RpcError(-32602, `Unknown tool: ${name}`);
  const key = cacheKey(name, args);
  const hit = getCached(key);
  if (hit !== undefined) return hit;
  // Compact JSON: agents do not need indentation, and it is ~30% smaller
  const text = JSON.stringify(await tool.run(args));
  setCached(key, text);
  return text;
}

async function callTool(params: Record<string, unknown> | undefined) {
  const name = typeof params?.name === "string" ? params.name : "";
  if (!TOOL_BY_NAME.has(name)) throw new RpcError(-32602, `Unknown tool: ${name}`);
  const args = params?.arguments && typeof params.arguments === "object" ? (params.arguments as Record<string, unknown>) : {};
  try {
    return { content: [{ type: "text", text: await runTool(name, args) }] };
  } catch (err) {
    // Input / not-found problems go back to the model so it can correct itself
    if (err instanceof ToolError) return { content: [{ type: "text", text: err.message }], isError: true };
    console.error(`[mcp] ${name} failed:`, err);
    return { content: [{ type: "text", text: "Internal error while reading the archive. Try again later." }], isError: true };
  }
}

async function dispatch(msg: JsonRpcMessage, ip: string): Promise<unknown> {
  const params = msg.params;
  switch (msg.method) {
    case "initialize": {
      const asked = typeof params?.protocolVersion === "string" ? params.protocolVersion : "";
      return {
        protocolVersion: PROTOCOL_VERSIONS.includes(asked) ? asked : PROTOCOL_VERSIONS[0],
        capabilities: { tools: { listChanged: false }, resources: { listChanged: false }, prompts: { listChanged: false } },
        serverInfo: SERVER_INFO,
        instructions: SERVER_INSTRUCTIONS,
      };
    }
    case "ping":
      return {};
    case "tools/list":
      return {
        tools: TOOLS.map(({ name, title, description, inputSchema }) => ({
          name,
          title,
          description,
          inputSchema,
          annotations: { title, readOnlyHint: true, destructiveHint: false, idempotentHint: true, openWorldHint: false },
        })),
      };
    case "tools/call":
      checkRateLimit(ip);
      return callTool(params);
    case "resources/list":
      return { resources: RESOURCES.map(({ uri, name, title, mimeType }) => ({ uri, name, title, mimeType })) };
    case "resources/templates/list":
      return {
        resourceTemplates: RESOURCE_TEMPLATES.map(({ uriTemplate, name, title, mimeType }) => ({ uriTemplate, name, title, mimeType })),
      };
    case "resources/read": {
      checkRateLimit(ip);
      const uri = typeof params?.uri === "string" ? params.uri.slice(0, 300) : "";
      const r = RESOURCES.find((x) => x.uri === uri);
      if (r) return { contents: [{ uri: r.uri, mimeType: r.mimeType, text: r.read() }] };
      const m = /^hac:\/\/(artifact|collection|reference)\/([\w-]{1,80})$/.exec(uri);
      const t = m && RESOURCE_TEMPLATES.find((x) => x.name === (m[1]));
      if (!m || !t) throw new RpcError(-32002, `Resource not found: ${uri}`);
      try {
        return { contents: [{ uri, mimeType: t.mimeType, text: await runTool(t.tool, { [t.arg]: m[2] }) }] };
      } catch (err) {
        if (err instanceof ToolError) throw new RpcError(-32002, err.message);
        throw err;
      }
    }
    case "prompts/list":
      return {
        prompts: PROMPTS.map(({ name, title, description, arguments: args }) => ({ name, title, description, arguments: args })),
      };
    case "prompts/get": {
      const p = PROMPT_BY_NAME.get(typeof params?.name === "string" ? params.name : "");
      if (!p) throw new RpcError(-32602, `Unknown prompt: ${String(params?.name)}`);
      const raw = params?.arguments && typeof params.arguments === "object" ? (params.arguments as Record<string, unknown>) : {};
      const args: Record<string, string> = {};
      for (const a of p.arguments) {
        const v = cleanText(raw[a.name], 200);
        if (a.required && !v) throw new RpcError(-32602, `Missing argument: ${a.name}`);
        if (v) args[a.name] = v;
      }
      return {
        description: p.description,
        messages: [{ role: "user", content: { type: "text", text: p.build(args) } }],
      };
    }
    default:
      throw new RpcError(-32601, `Method not found: ${msg.method}`);
  }
}

async function answer(msg: unknown, ip: string): Promise<JsonRpcResponse | null> {
  if (!msg || typeof msg !== "object" || Array.isArray(msg)) {
    return { jsonrpc: "2.0", id: null, error: { code: -32600, message: "Invalid request" } };
  }
  const m = msg as JsonRpcMessage;
  // Notifications (no id) and responses to us (no method) get no answer
  if (m.id === undefined || typeof m.method !== "string") return null;
  try {
    return { jsonrpc: "2.0", id: m.id, result: await dispatch(m, ip) };
  } catch (err) {
    const e = err instanceof RpcError ? err : new RpcError(-32603, "Internal error");
    if (!(err instanceof RpcError)) console.error("[mcp]", err);
    return { jsonrpc: "2.0", id: m.id, error: { code: e.code, message: e.message } };
  }
}

export const CORS_HEADERS: Record<string, string> = {
  // Public, read-only, no cookies: any origin (browser-based MCP clients) may call it
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Methods": "POST, GET, DELETE, OPTIONS",
  "Access-Control-Allow-Headers": "content-type, accept, authorization, mcp-protocol-version, mcp-session-id, last-event-id",
  "Access-Control-Expose-Headers": "mcp-session-id",
  "Access-Control-Max-Age": "86400",
};

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { ...CORS_HEADERS, "Content-Type": "application/json; charset=utf-8", "Cache-Control": "no-store" },
  });

export async function handleMcpPost(request: Request): Promise<Response> {
  const text = await request.text();
  if (text.length > MAX_BODY_BYTES) {
    return json({ jsonrpc: "2.0", id: null, error: { code: -32600, message: "Request too large" } }, 413);
  }
  let body: unknown;
  try {
    body = JSON.parse(text);
  } catch {
    return json({ jsonrpc: "2.0", id: null, error: { code: -32700, message: "Parse error" } }, 400);
  }

  const ip = clientIp(request.headers);
  if (Array.isArray(body)) {
    if (body.length === 0 || body.length > 20) {
      return json({ jsonrpc: "2.0", id: null, error: { code: -32600, message: "Invalid batch" } }, 400);
    }
    const heavy = body.filter(
      (m) => m && typeof m === "object" && ["tools/call", "resources/read"].includes((m as JsonRpcMessage).method || ""),
    ).length;
    if (heavy > MAX_CALLS_PER_BATCH) {
      return json(
        { jsonrpc: "2.0", id: null, error: { code: -32600, message: `At most ${MAX_CALLS_PER_BATCH} tool calls per batch` } },
        400,
      );
    }
    const out = (await Promise.all(body.map((m) => answer(m, ip)))).filter((r): r is JsonRpcResponse => r !== null);
    return out.length > 0 ? json(out) : new Response(null, { status: 202, headers: CORS_HEADERS });
  }

  const out = await answer(body, ip);
  if (!out) return new Response(null, { status: 202, headers: CORS_HEADERS });
  const limited = "error" in out && out.error.code === -32000;
  return json(out, limited ? 429 : 200);
}

/** GET (SSE stream) and DELETE (session end): not offered by a stateless server. */
export function methodNotAllowed(): Response {
  return new Response(
    JSON.stringify({ jsonrpc: "2.0", id: null, error: { code: -32000, message: "Method not allowed. POST JSON-RPC messages to this endpoint." } }),
    { status: 405, headers: { ...CORS_HEADERS, Allow: "POST, OPTIONS", "Content-Type": "application/json" } },
  );
}
