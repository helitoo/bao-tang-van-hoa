# Hàm Anh Các: working rules for this repo

These are the rules helitoo, the repo owner, set for every change. Coding agents (Claude Code, Qwen Code, Cursor and others) read this file before touching code, and human contributors follow the same steps. An agent works on behalf of the contributor who runs it: that contributor owns the branch and the PR, and answers the review.

## The project

- A digital archive of Vietnamese cultural and historical artifacts, live at https://btvh.vercel.app. The interface has 6 locales (vi, en, fr, zh, ja, ko). Artifact names and descriptions are always in Vietnamese.
- Next.js 16 (App Router), data in Supabase (Postgres), hosted on the free Vercel plan. The README explains the caching layers and the search algorithm.
- The site calls no LLM. `/api/mcp` is a public, read-only MCP server (`lib/mcp/`): the visitor's own agent does the reasoning, and the server only looks things up and returns page links to cite.
- The reference library is about 60% French and 40% Vietnamese. Chinese characters appear only as side notes, never as the main language of a book. Any text feature (search, OCR, normalisation) has to work for French and for Vietnamese typed with or without diacritics.

## Commands

```bash
npm run dev     # local server, needs a .env file (see "Getting Started" in the README)
npm run build   # must pass before you open a PR
npm run lint
```

A push or merge to `main` deploys to production (`.github/workflows/deploy.yml`). Never push to `main` directly. Every change goes through a PR.

## Every PR

1. Work on your own branch, one topic per PR.
2. Estimate the four limits below for the feature.
3. Fill in the PR description from `.github/pull_request_template.md`:
   - A short description: what changed and why.
   - A use case diagram: who uses the feature (visitor, admin, an agent through MCP, contributor...) and for what.
   - A sequence diagram of the whole flow, end to end: user, browser, Next.js route, cache, Supabase or an outside service, and back.
   - The table of the four limits, with your estimate and how you got it.
4. Draw both diagrams in Mermaid inside the PR description so GitHub renders them. Mermaid has no use case diagram type, so use a `flowchart`: actors outside, use cases as rounded nodes inside a `subgraph` named after the system.
5. helitoo reviews every PR by hand, without AI. The diagrams and the description must be enough to understand the change without running it. The author never merges their own PR.

## The four limits

A feature must stay under half of each free quota:

| Metric | What it counts | Free quota | Limit per feature |
| --- | --- | --- | --- |
| Fluid Active CPU | Total CPU time of Vercel Functions running on Fluid | 4 h/month | under 2 h/month |
| Writes (ISR) | Write Units used to store new ISR data | 200K/month | under 100K/month |
| Database storage | Postgres size on Supabase | 500 MB | under 250 MB |
| File storage | Stored files | 1 GB | under 500 MB |

If a feature cannot meet all four, or raises any other concern (cost, data rights, security, a paid service), stop and tell helitoo before going further.

How to estimate:

- **CPU:** CPU time per call × calls per month. Routes marked `force-dynamic` (`/api/mcp`, `/api/random`, `/api/contribute`, `/api/admin/*`) run on every request. The real figures are under Usage in the Vercel dashboard.
- **ISR writes:** every time a page is rendered and stored again (its `revalidate` runs out, or `revalidateTag` is called) is one write, times the number of locales and pages affected. Pages are cached for one day (`revalidate = 86400`); do not shorten that without a reason.
- **Database:** measure with `select pg_size_pretty(pg_total_relation_size('public.<table>'));` on sample data, then scale to the expected row count. Indexes count.
- **Files:** the repo stores image URLs only, no binaries. A feature that stores files (images, PDFs, scans) must say where they go and how much space they take in total.

## Already in the code, keep it that way

- Public reads use the publishable key. RLS allows only `SELECT`, and only for artifacts with `status = 'ACTIVE'`. The secret key (`SUPABASE_SECRET_KEY`) is used only in `app/api/admin/*` and `app/api/contribute`.
- Env vars that hold keys have no `NEXT_PUBLIC_` prefix. Never commit a `.env` file.
- Saves in `/admin` do not revalidate one by one; the Publish button revalidates once for the whole batch. Card links use `prefetch={false}`. Both keep ISR writes low.
- The MCP server is read-only and rate limited per IP (`MCP_IP_PER_MINUTE`). Every result carries a `url` to cite.
- Schema changes go in a file under `supabase/migrations/`.

## Skills

`.claude/skills/` holds the `supabase` and `supabase-postgres-best-practices` skills. Use them for migrations, RLS and indexes.
