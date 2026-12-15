---
name: hac-mcp
description: Rules for changing the public MCP server of Hàm Anh Các (/api/mcp, lib/mcp/, lib/references.ts, scripts/mcp/, the books tables). Use before adding or changing a tool, prompt, resource, limit or the reference list, and before opening a PR that touches them.
---

# Changing the MCP server of Hàm Anh Các

The MCP server lets visitors' own AI agents read the archive. The site pays for every call on the Vercel Hobby and Supabase Free plans, and anyone on the internet can call it. Read this file in full before you change anything under `lib/mcp/`.

## What must stay true

1. **Read-only.** No tool writes to Supabase, the file system, the Next.js cache or anything else. Every tool has `readOnlyHint: true` and `destructiveHint: false`.
2. **No model call.** The site runs no LLM and calls no AI API. A tool selects, filters and quotes; the visitor's agent does the writing.
3. **Quotes stay quotes.** `facts` of `build_concept_brief` are copied word for word from one artifact and carry its link. Never paraphrase, translate or merge them on the server. A book page is quotable only when its status is `ok`.
4. **No new dependency, no secret.** Use the publishable key through `getSupabase()`. Never read `SUPABASE_SECRET_KEY` or `REVALIDATE_SECRET` from MCP code.
5. **No schema change without the owner.** A new table, column, index or SQL function goes in its own migration in `supabase/migrations/` and is named in the PR. The deploy workflow does not run migrations; the owner runs them.
6. **Reference ids are stable.** Ids in `lib/references.ts` are used in agents' calls and in `hac://reference/{id}`. Add new ids, never rename old ones. The `/references` page reads the same list, so its text must not change by accident.

## Budget

Every feature must stay under half of each free quota. If a change cannot, stop and tell the owner in the PR.

| Quota (per month) | Free | Half | How the MCP server stays under it |
| --- | ---: | ---: | --- |
| Fluid Active CPU | 4 h | 2 h (7,200 s) | `npm run mcp:check` fails above 20 ms of CPU per uncached call on average |
| ISR writes | 200,000 | 100,000 | MCP code never calls `unstable_cache`, `revalidatePath` or `revalidateTag` |
| Database storage | 500 MB | 250 MB | only the books tables grow; give an estimate in the PR when adding pages |
| File storage | 1 GB | 500 MB | the MCP server stores no file |

Limits that protect the budget (`lib/mcp/server.ts`): 60 calls per IP per minute, 1,500 per IP per day, 600 per instance per minute, 5 calls per batch, 64 KB per request, results kept 10 minutes in memory. Raise a limit only with a measurement in the PR.

## Adding or changing a tool

Update all of these in the same PR. `npm run mcp:check` fails when one is missing.

- `lib/mcp/tools.ts`: the function, the entry in `TOOLS` (input schema with `maxLength`, `maximum` and `maxItems` on every field), and `SERVER_INSTRUCTIONS` if agents need to know when to call it.
- `components/homepage/McpSection.tsx`: `MCP_TOOLS`.
- `lib/messages/{vi,en,fr,zh,ja,ko}.json`: `mcp_tool_<name>`, one short line in each language.
- `app/llms.txt/route.ts` and the MCP section of `README.md`.
- `scripts/mcp/check.mjs`: a call with typical arguments, one bad input, and the tool in the CPU loop. Add fixture rows in `scripts/mcp/fixtures.mjs` when the test needs them. Fixtures are fake data: never copy real records into them.

Each tool result:

- carries the page `url` of every artifact, collection and reference it returns;
- stays under 100 KB (cut long texts, page long lists);
- returns a `ToolError` with a hint for bad input, never a stack trace;
- says what is missing instead of guessing (`warnings`, `available: false`).

## Checks before a PR

```bash
npx tsc --noEmit -p .
npx eslint lib/mcp lib/references.ts lib/rateLimit.ts scripts/mcp
npm run mcp:check
```

`mcp:check` builds the site against the fake Supabase of `scripts/mcp/`, so it needs no `.env`. It prints CPU per tool call and how many calls per month fit in half the CPU quota. Copy those numbers into the PR.

## The PR

- Work on a branch, open the PR as a draft, write it in English.
- Include a use case diagram and a sequence diagram (Mermaid) of the change, a short description, the budget table with the measured numbers, and what was not tested (for example, the real Supabase).
- Do not merge it yourself: `main` deploys to production on every push. The owner reviews by hand and merges.

This file has the same content in `.claude/skills/hac-mcp/`, `.agents/skills/hac-mcp/` and `.qwen/skills/hac-mcp/`. Edit all three; `mcp:check` compares them.
