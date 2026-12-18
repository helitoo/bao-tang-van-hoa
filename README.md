## Overview

The goal of this project is to build _a digital archive for searching information about ancient artifacts in Vietnam_. Support for Vietnamese, English, Chinese, Japanese, and Korean languages.

## Tech Stack

The website is a Next.js project that reads its data from Supabase (Postgres). Data is fetched on the server only, and every page gets just the slice it renders. The one exception is the search index, which the browser downloads once and keeps in IndexedDB so that searching costs no server function (see [Data & caching](#data--caching)). Search is a field-weighted keyword search, built for Vietnamese with or without accents (see [Search algorithm](#search-algorithm)).

**Frontend**:

- Next.js v16 (App Router, React Server Components).

**Data Layer**:

- Supabase (Postgres).

**Deployment**:

- Vercel: admin, MCP server, `/api/*`.
- Cloudflare Pages: static public site built by `site/` (in transition, see [docs/van-hanh.md](docs/van-hanh.md)).

## Data & caching

```
Supabase ──(pages of 400 rows)──> Data Cache (1 week, tagged) ──> server pages ──(one slice)──> browser
```

**1. Reading from Supabase** (`lib/serverArtifacts.ts`)

- The server uses the publishable key. Row Level Security only allows `SELECT`, and on `artifacts` only for `status = 'ACTIVE'`. The env vars have no `NEXT_PUBLIC_` prefix, so the browser never talks to Supabase.
- Artifacts are read in pages of 400 rows (`.range()`), ordered by `id` desc. This stays under PostgREST's 1000-row limit, and the filter matches the partial index `artifacts_public_id_desc_idx`. Categories and collections come in the same query through the junction tables.

**2. Caching layers**

| Layer                                 | Scope                       | Lifetime               | Purpose                                                                                                                                                                                   |
| ------------------------------------- | --------------------------- | ---------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Next.js Data Cache (`unstable_cache`) | All requests, all instances | 1 week, or on demand   | One entry per 400-row page (an entry is limited to 2 MB). Supabase is queried about once a week, plus once per publish.                                                                  |
| ISR (`revalidate = 604800`)           | Rendered HTML per locale    | 1 week, or on demand   | Home, collection, map, download and artifact pages are served as static HTML. Artifact and collection pages render on first visit. `/search` is static too: it reads its filters from the URL in the browser. |
| React `cache()`                       | One render                  | One request            | Layout, page and `generateMetadata` share a single fetch.                                                                                                                                 |
| Stable array + search index           | Server instance memory      | Until the data changes | `fetchArtifactsServer` returns the same array while the content fingerprint is unchanged, so the search index is built only once (first search ~180 ms, then ~20 ms).                     |
| Browser search index                  | Memory, sessionStorage, IndexedDB | Until the data version changes | `lib/clientIndex.ts`. `/api/search-index` (whole index, ~1.5 MB, ~250 KB gzipped) and `/api/data-version` are static ISR routes refreshed with the pages. A tab checks the version at most every 10 min (sessionStorage) and downloads the index only when its IndexedDB copy is outdated. |
| Last-known-good copy                  | Server instance memory      | Until the next success | Served if Supabase is unreachable.                                                                                                                                                        |

**3. Refreshing after an edit in Supabase**

```bash
curl -X POST https://<site>/api/revalidate -H "Authorization: Bearer $REVALIDATE_SECRET"
# only one dataset: ...?tag=artifacts  or  ?tag=collections
```

This can also be set up as a Supabase Database Webhook on the artifact, collection and junction tables. Without it, data refreshes on its own within a day.

Saves in `/admin` do not refresh the site one by one: each refresh re-renders and re-caches every page (Vercel ISR writes and CPU). Saved edits are counted, and the **Publish** button in the admin header refreshes the site once for all of them. Batch tools publish once when a run ends. Card links (`ArtifactCard`, `CollectionCard`) use `prefetch={false}` for the same reason: prefetching every visible card renders pages nobody opened.

**4. What each page sends to the browser**

Pages receive only what they display. `/search`, `/saved` and the random button share the browser search index instead.

| Page                              | Data sent                                                                                                                                  |
| --------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| Home                              | Total and per-category counts, computed over **all** artifacts; the 12 newest artifacts; the 6 newest collections                          |
| `/search`                         | Static HTML. Filtering, ranking and paging (32 per page) run in the browser on the search index; a filter or page change only rewrites the URL. |
| `/map`                            | Architecture artifacts with coordinates, marker fields only                                                                                |
| `/artifact/[id]`                  | The artifact, plus "same collection" and "similar" cards computed on the server. Unknown ids return 404.                                   |
| `/collection`, `/collection/[id]` | Collection summaries (count + cover) / the collection's cards                                                                              |
| `/saved`                          | Nothing: the saved ids (localStorage) are looked up in the browser search index                                                            |
| `/download`                       | Nothing; the file is generated by `GET /api/export?format=csv\|txt&fields=...`                                                             |
| Random button                     | Picked from the browser search index when it is already stored, otherwise one id from `GET /api/random`                                    |

Cards use `ArtifactSummary`: id, name, short description, categories, image and era. No descriptions or image lists.

## Search algorithm

Implemented in `lib/search.ts` and called from `app/[locale]/search/getFilteredArtifacts.ts`, after the category and color filters. It runs in the browser for `/search` (on `/api/search-index`) and on the server for `/api/artifacts?query=` and the MCP tools.

**1. Index.** Each artifact's fields are split into words. Every word is stored twice on server process's RAM: as written (lowercase) and without accents (`Đồng` → `dong`). Document frequencies are also stored, for IDF.

**2. Accent mode.** Vietnamese words collide once accents are removed: _trống_ (drum) / _trong_ (inside), _rồng_ (dragon) / _rộng_ (wide).

- Query typed **with** accents → matched accent-exactly.
- Query typed **without** accents → matched accent-insensitively (`trong dong` finds _Trống đồng_).
- If an accented query finds nothing (for example, a wrong accent), it is retried without accents.

**3. Word matching**

| Match                                                  | Quality | Example            |
| ------------------------------------------------------ | ------- | ------------------ |
| Same word                                              | 1.00    | `đồng` = _đồng_    |
| Prefix of the **last** query word (typing in progress) | 0.60    | `trốn` → _trống_   |
| 1 typo, words of 6+ letters                            | 0.50    | `trongg` → _trống_ |
| 2 typos, words of 10+ letters                          | 0.35    |                    |

- Typos use the optimal string alignment distance.
- Typos are counted on letters only: two words that differ only by accents are different words, not typos.
- Numbers only match exactly.

**4. Score**

```
score = Σ over query words ( best match quality × field weight × IDF(word) )
      + phrase bonus   (consecutive query words side by side, in the best field)
      + name bonus     (name equals / starts with the whole query)
```

- Field weights: name 10, short description 5, categories 4, description 4, location 3, author 2, era 2. Descriptions are written to carry searchable keywords, so a description match counts as much as a category match. Only the best match per field counts, so a long description does not score higher just because it is long.
- IDF = `log(1 + N / (df + 1))`: rare words count more than common ones (_trống_ > _đồng_).

**5. Filtering**

- A result must contain every meaningful query word (for 1–2 words) or two thirds of them (for longer queries).
- Function words typed with accents (_của_, _và_, _một_...) are optional and weigh 20%. Unaccented words are never treated as function words, because `den` may be _đền_, `do` may be _đồ_, `trong` may be _trống_.
- Scores are normalized to the best result (= 1). Results under 0.08 are dropped, which removes weak description-only matches when the query clearly names something.

**6. Ordering with colors.** With a color filter, results are sorted by score first. Results within 0.1 of each other are ordered by color distance (redmean formula, similarity threshold 100).

The "similar artifacts" block on the artifact page uses a separate, simpler ranking: shared categories and era, then text similarity (`lib/fuzzySearching.ts`).

### MCP server (bring your own AI)

The site calls no LLM. Instead, `/api/mcp` is a public, read-only [MCP](https://modelcontextprotocol.io) server: visitors add `https://btvh.vercel.app/api/mcp` as a connector in their own agent (Claude, ChatGPT, Cursor, Claude Code...), and that agent searches and reads the archive with these tools (`lib/mcp/tools.ts`):

- `open_url`: the data behind any link of the site (artifact, collection, collection list, `/search?...` with its filters, map, Library, home). Visitors can simply paste a link into the chat.
- `search_artifacts` (query, OR `keywords`, AND `categories`, colors, paging), `get_artifact` (full record + collections + similar), `list_collections`, `get_collection`, `list_categories` (ids, counts, preset colors), `get_map_artifacts` (optional bounding box), `get_site_stats`.
- `list_references` and `get_reference`: the 39 items of the Library page (`/references`), with filters by kind, language and words. Each item says how many artifacts cite it, either by a source link or by naming the book in their text. A book also lists the collections that hold its scanned pages (collections named after the book).
- `search_sources`: the artifacts taken from a website or from one source link, and the most cited sites when called without arguments.
- `search_book_pages`: full-text search inside the scanned books, page by page (see [Reference books](#reference-books)). Until those tables exist it answers `available: false`.
- `build_concept_brief`: material for writing about a topic (topic, collection, categories or a mix). It returns the matching artifacts, up to 40 facts copied word for word from their descriptions, each with its artifact link, the collections and references involved, and `usage_rules`. With `purpose: "video"` it also returns `video_format`, the beat order of the site's own short videos.
- `compare_artifacts`: 2 to 6 artifacts side by side.
- Prompts (`research_topic`, `explain_artifact`, `create_culture_game`, `create_short_video`, `compare_artifacts`) tell the visitor's agent which tools to call and how to use the result. They contain no model call.
- Resources `hac://guide`, `hac://categories`, `hac://references`, and templates `hac://artifact/{id}`, `hac://collection/{id}`, `hac://reference/{id}`.

Reference data lives in `lib/references.ts`, shared by the `/references` page and the MCP server. Item ids are stable slugs used in MCP calls, so do not rename them.

Transport: Streamable HTTP, stateless, plain JSON answers (`lib/mcp/server.ts`, no SDK). Data comes from the same cached public data as the pages, so the new tools add no Supabase query and no ISR write, except `search_book_pages`, which calls one SQL function per uncached call. Results are compact JSON and are kept for 10 minutes in memory per instance (`lib/mcp/resultCache.ts`). Limits per server instance:

- per IP: `MCP_IP_PER_MINUTE` (60) and `MCP_IP_PER_DAY` (1,500) tool calls;
- all IPs together: `MCP_INSTANCE_PER_MINUTE` (600) tool calls;
- at most 5 tool calls or resource reads in one JSON-RPC batch, 64 KB per request.

Listing tools, prompts and resources is not counted. Every result carries the page `url` so agents can cite it. The home page has a "connect your AI" section, and `/llms.txt` advertises the endpoint.

`npm run mcp:check` builds the site against a fake Supabase (`scripts/mcp/`), calls every tool, prompt and resource, checks the limits and measures CPU per call against half of the Hobby CPU quota. It reads no secret and touches neither Supabase nor Vercel. The CI job `.github/workflows/mcp-check.yml` runs it on pull requests that touch the MCP code. Rules for changing the MCP server are in `.claude/skills/hac-mcp/SKILL.md`.

`kw` is a filter of the quick search: an artifact matches if it matches **any** `kw` value (OR), whereas the words of `query` must all match. The `search_url` returned by `search_artifacts` uses it.

Test locally with the MCP Inspector (`npx @modelcontextprotocol/inspector`, transport "Streamable HTTP", URL `http://localhost:3000/api/mcp`) or `claude mcp add --transport http ham-anh-cac http://localhost:3000/api/mcp`.

### Reference books

The old books of the Library can be searched page by page. `supabase/migrations/20261221000000_books.sql` adds two tables and one function:

- `books`: one row per book, with its main language, `fr` or `vi`. About 60% of the books are French and 40% Vietnamese. Hán characters appear only as notes and do not change the language of a book.
- `book_pages`: one row per scanned page, with the text (OCR or transcription), the printed page label, the URL of the page image (the image itself is not stored), where the text comes from, a review status and a `has_han` flag.
- `search_book_pages(queries, in_book, max_rows)`: full-text search, French rules for French books and plain words for Vietnamese ones, accents ignored, colonial spellings such as "Phu'o'ng" matched. It does not translate, so agents send one wording per language.

The migration is not run by the deploy workflow: run it once in the Supabase SQL editor. Everyone can read the tables; only the secret key can write. How to export a book into these tables is in [the reference-book data contract](docs/reference-book-data-contract.md). Check the rights of each scan before loading its full text.

To load a book scanned on archive.org, run on your own computer:

```bash
npm run books:csv -- --id lerituelfunerair00dumo --language fr --book-id 1
```

It reads the OCR text archive.org already made for the item (`<id>_djvu.xml`, or `<id>_hocr.html`) and its printed page numbers, runs no OCR itself and writes to `data/books/<id>/`:

- `book.sql`: paste it into the Supabase SQL editor. It finds the book id by its url, and running it again adds nothing and overwrites no page.
- `books.csv` and `book_pages.csv`: the same rows for the Table Editor import. Import `books.csv` first and check that the new id is the `--book-id` you gave.

Every page comes in as `review`. `npm run books:check` tests the script on fake files; with `BOOKS_PG` set to an empty test database it also runs the migration, both imports and a few searches (CI does this on a throwaway Postgres).

`search_book_pages` on the MCP server returns at most 10 pages, cuts each text at 1,500 characters and sets `quote_ok` only for pages whose status is `ok`. A page still in `review` has to be checked against its image before anyone quotes it.

Storage: text plus search index take roughly 2 MB for a 300-page book (estimate, not measured on Supabase), so 50 books stay well under half of the 500 MB free database.

## Getting Started

First, load the data into Supabase: run `data/insert.sql` in the Supabase SQL editor, or with `supabase db query --remote -f data/insert.sql`. Regenerate it with `python data/convert_to_sql.py` after changing the CSVs in `data/`. The script also creates the indexes and the read-only RLS policies, and removes any older catch-all `using (true)` read policies.

Then create the file `.env` at the root (see the comments in `.env` for where to find each value):

1. `SUPABASE_URL`: Project URL (`https://<project-ref>.supabase.co`).
2. `SUPABASE_PUBLISHABLE_KEY`: Publishable key (`sb_publishable_...`). Server-only, never exposed to the browser.
3. `REVALIDATE_SECRET`: Random string protecting `POST /api/revalidate`.
4. `NEXT_PUBLIC_SITE_URL`: Public site URL, e.g. `https://btvh.vercel.app`.
5. `MCP_IP_PER_MINUTE`, `MCP_IP_PER_DAY`, `MCP_INSTANCE_PER_MINUTE` (optional): limits of `/api/mcp`, see above (60, 1500, 600).

Then, run the development server:

```bash
npm run dev
# or
yarn dev
# or
pnpm dev
# or
bun dev
```

Open [http://localhost:3000](http://localhost:3000) with your browser to see the result.
