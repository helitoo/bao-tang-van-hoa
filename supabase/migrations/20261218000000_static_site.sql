-- Static site on Cloudflare Pages: search moved to Postgres, publish history.
-- Run once in the Supabase SQL editor (or `supabase db push`).
-- Additive only: the current Vercel site keeps working unchanged.
--
-- 1. Search columns on artifacts (accent-folded and accented tsvector, folded
--    name for typo tolerance), used by search_artifacts().
-- 2. site_pages: what the static site currently serves. The public RPCs only
--    return artifacts listed here, so a link never points to a missing page.
-- 3. releases / release_pages: publish history, server (service_role) only.
-- 4. Public RPCs for the static site and the MCP server (publishable key):
--    search_artifacts, artifact_cards, random_artifact_id.

create extension if not exists pg_trgm with schema extensions;
create extension if not exists unaccent with schema extensions;

-- ------------------------------------------------------------ f_unaccent
-- unaccent() is only STABLE (it reads a dictionary), so it cannot be used in
-- a generated column. Pinning the dictionary makes the result fixed:
-- "Trống đồng" -> "Trong dong", "céramique" -> "ceramique".
create or replace function public.f_unaccent(t text)
returns text
language sql
immutable
parallel safe
strict
set search_path = ''
as $$
  select extensions.unaccent('extensions.unaccent'::regdictionary, t)
$$;

-- -------------------------------------------------------- search columns
-- Weights: name A, short description B, author / location / date C,
-- description D. 'simple' = no stemming, no stop words (Vietnamese/French).
alter table public.artifacts
  add column if not exists search_name text
    generated always as (lower(public.f_unaccent(coalesce(name, '')))) stored,
  add column if not exists search_tsv tsvector
    generated always as (
      setweight(to_tsvector('pg_catalog.simple', public.f_unaccent(coalesce(name, ''))), 'A') ||
      setweight(to_tsvector('pg_catalog.simple', public.f_unaccent(coalesce(short_description, ''))), 'B') ||
      setweight(to_tsvector('pg_catalog.simple', public.f_unaccent(
        coalesce(author, '') || ' ' || coalesce(location, '') || ' ' || coalesce(artifact_date, ''))), 'C') ||
      setweight(to_tsvector('pg_catalog.simple', public.f_unaccent(coalesce(description, ''))), 'D')
    ) stored,
  -- Accented copy: a query typed with accents matches accents exactly
  -- ("trống" drum must not match "trong" inside), like lib/search.ts did.
  add column if not exists search_tsv_vi tsvector
    generated always as (
      setweight(to_tsvector('pg_catalog.simple', coalesce(name, '')), 'A') ||
      setweight(to_tsvector('pg_catalog.simple', coalesce(short_description, '')), 'B') ||
      setweight(to_tsvector('pg_catalog.simple',
        coalesce(author, '') || ' ' || coalesce(location, '') || ' ' || coalesce(artifact_date, '')), 'C') ||
      setweight(to_tsvector('pg_catalog.simple', coalesce(description, '')), 'D')
    ) stored;

create index if not exists artifacts_search_tsv_idx on public.artifacts using gin (search_tsv);
create index if not exists artifacts_search_tsv_vi_idx on public.artifacts using gin (search_tsv_vi);
create index if not exists artifacts_search_name_trgm_idx
  on public.artifacts using gin (search_name extensions.gin_trgm_ops);

-- ------------------------------------------------------------ site_pages
-- One row per file of the static site, written by the publish job (through
-- the Vercel admin API, service_role). kind = 'artifact' rows are the
-- published artifacts.
create table if not exists public.site_pages (
  path text primary key,
  kind text not null check (kind in ('artifact', 'collection', 'page', 'file')),
  entity_id bigint,
  content_hash text not null,
  -- Related artifacts shown on an artifact page, reused until it changes
  related_ids bigint[] not null default '{}',
  -- artifacts.updated_at / collections.updated_at the page was built from
  source_updated_at timestamptz,
  release_id bigint,
  published_at timestamptz not null default now()
);

create index if not exists site_pages_kind_entity_idx on public.site_pages (kind, entity_id);
-- Pages listing a given artifact (re-render them when it changes or goes)
create index if not exists site_pages_related_ids_idx on public.site_pages using gin (related_ids);

alter table public.site_pages enable row level security;
drop policy if exists site_pages_public_read on public.site_pages;
create policy site_pages_public_read on public.site_pages
  for select to anon, authenticated using (true);
revoke all on table public.site_pages from anon, authenticated;
grant select on table public.site_pages to anon, authenticated;

-- -------------------------------------------------------------- releases
create table if not exists public.releases (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  trigger text not null check (trigger in ('admin', 'github')),
  created_by text,
  status text not null default 'queued'
    check (status in ('queued', 'running', 'succeeded', 'failed')),
  full_related boolean not null default false,
  pages_added integer not null default 0,
  pages_updated integer not null default 0,
  pages_removed integer not null default 0,
  commit_sha text,
  deployment_url text,
  error text,
  finished_at timestamptz
);

create table if not exists public.release_pages (
  release_id bigint not null references public.releases (id) on delete cascade,
  path text not null,
  action text not null check (action in ('add', 'update', 'remove')),
  primary key (release_id, path)
);

alter table public.site_pages
  drop constraint if exists site_pages_release_id_fkey;
alter table public.site_pages
  add constraint site_pages_release_id_fkey
  foreign key (release_id) references public.releases (id) on delete set null;
create index if not exists site_pages_release_id_idx on public.site_pages (release_id);

-- RLS on with no policy: only the server (secret key) reads or writes them
alter table public.releases enable row level security;
alter table public.release_pages enable row level security;
revoke all on table public.releases, public.release_pages from anon, authenticated;
grant all on table public.site_pages, public.releases, public.release_pages to service_role;

-- ---------------------------------------------------------------- colors
-- Colors stored as packed 0xRRGGBB integers (colors_rgb), so the color
-- filters do arithmetic only. Anything that is not #RRGGBB is ignored.
create or replace function public.hex_to_rgb(c text[])
returns integer[]
language sql
immutable
parallel safe
set search_path = ''
as $$
  select coalesce(array_agg(('x' || substr(h, 2))::bit(24)::integer order by n), '{}')
  from unnest(c) with ordinality as t(h, n)
  where h ~ '^#[0-9A-Fa-f]{6}$'
$$;

alter table public.artifacts
  add column if not exists colors_rgb integer[]
    generated always as (public.hex_to_rgb(colors)) stored;

-- "Redmean" perceptual distance between two packed colors, the same formula
-- as getColorDistance() in app/[locale]/search/getFilteredArtifacts.ts.
-- No SET search_path on purpose: only built-in operators, and it lets
-- Postgres inline the function (search with color filters runs ~10x faster).
create or replace function public.rgb_distance(a integer, b integer)
returns double precision
language sql
immutable
parallel safe
as $$
  select sqrt(
    (2 + ((a >> 16) + (b >> 16)) / 512.0::float8) * (((a >> 16) - (b >> 16))::float8 ^ 2)
    + 4 * ((((a >> 8) & 255) - ((b >> 8) & 255))::float8 ^ 2)
    + (2 + (255 - ((a >> 16) + (b >> 16)) / 2.0::float8) / 256) * (((a & 255) - (b & 255))::float8 ^ 2)
  )
$$;

-- ----------------------------------------------------------- _words_query
-- Words of a text -> tsquery: every word required, the last one as a prefix
-- (typing in progress). Tokenized by the same parser as the tsvector columns.
create or replace function public._words_query(t text, last_prefix boolean)
returns tsquery
language sql
immutable
parallel safe
set search_path = ''
as $$
  select case when count(*) = 0 then null else to_tsquery('pg_catalog.simple',
    string_agg(
      quote_literal(w.lexeme) || case when last_prefix and w.n = w.total then ':*' else '' end,
      ' & ' order by w.n
    )
  ) end
  from (
    select l.lexeme, row_number() over (order by l.pos) as n, count(*) over () as total
    from (
      select u.lexeme, u.positions[1] as pos
      from unnest(to_tsvector('pg_catalog.simple', coalesce(t, ''))) u
    ) l
  ) w
$$;

-- ------------------------------------------------------- search_artifacts
-- The /search page and the MCP tool search_artifacts. Filters, as on the
-- current /search page:
--   q              all words must match; typed with accents -> accent-exact,
--                  retried without accents, then with typo tolerance on names
--   keywords       OR: an artifact matches if it matches ANY keyword
--   include_cats   AND: every category required
--   exclude_cats   none of these categories
--   include_colors AND: a similar color (distance <= 100) for each of them
--   exclude_colors no color similar to any of them
--   collection_id  only artifacts of this collection
-- Order: relevance when searching by text, else closest color, else newest.
-- One page per call: size <= 48, page <= 200. `total` = all matches.
create or replace function public.search_artifacts(
  q text default '',
  keywords text[] default '{}',
  include_cats bigint[] default '{}',
  exclude_cats bigint[] default '{}',
  include_colors text[] default '{}',
  exclude_colors text[] default '{}',
  collection_id bigint default null,
  page integer default 1,
  size integer default 32
)
returns table (
  id bigint,
  name text,
  short_description text,
  main_image_url text,
  artifact_date text,
  location text,
  author text,
  colors text[],
  categories bigint[],
  total bigint
)
language plpgsql
stable
security invoker
set search_path = ''
as $$
#variable_conflict use_variable
declare
  v_q text := left(normalize(coalesce(q, ''), nfc), 200);
  v_size integer := least(greatest(coalesce(size, 32), 1), 48);
  v_page integer := least(greatest(coalesce(page, 1), 1), 200);
  v_cats bigint[] := coalesce(include_cats[1:8], '{}');
  v_ex_cats bigint[] := coalesce(exclude_cats[1:8], '{}');
  v_colors integer[] := public.hex_to_rgb(include_colors[1:3]);
  v_ex_colors integer[] := public.hex_to_rgb(exclude_colors[1:3]);
  v_kw tsquery;
  v_vi tsquery;
  v_fold tsquery;
  v_name text;
  v_ids bigint[];
  v_scores real[];
  v_has_q boolean;
begin
  v_vi := public._words_query(v_q, true);
  v_fold := public._words_query(public.f_unaccent(v_q), true);
  v_has_q := v_fold is not null;

  -- Keywords: each one is a full query, any of them may match
  select string_agg(public._words_query(public.f_unaccent(left(k, 40)), false)::text, ' | ')::tsquery
    into v_kw
  from unnest(keywords[1:8]) k
  where public._words_query(public.f_unaccent(left(k, 40)), false) is not null;

  if v_has_q then
    -- 1. Accent-exact, only when the query has accents
    if v_vi is distinct from v_fold then
      select array_agg(a.id), array_agg(pg_catalog.ts_rank(a.search_tsv_vi, v_vi))
        into v_ids, v_scores
      from public.artifacts a
      where a.search_tsv_vi @@ v_vi;
    end if;
    -- 2. Accent-insensitive
    if v_ids is null then
      select array_agg(a.id), array_agg(pg_catalog.ts_rank(a.search_tsv, v_fold))
        into v_ids, v_scores
      from public.artifacts a
      where a.search_tsv @@ v_fold;
    end if;
    -- 3. Typos: names similar to the whole query ("trongg" -> "trống")
    if v_ids is null then
      v_name := lower(public.f_unaccent(v_q));
      select array_agg(a.id), array_agg(extensions.similarity(a.search_name, v_name))
        into v_ids, v_scores
      from public.artifacts a
      where a.search_name operator(extensions.%) v_name;
    end if;
    if v_ids is null then
      return;
    end if;
  end if;

  return query
  with cand as (
    select c.cid, c.score
    from unnest(v_ids, v_scores) as c(cid, score)
  ),
  hits as (
    select
      a.id as aid,
      coalesce(cand.score, 0)
        + case when v_kw is null then 0 else pg_catalog.ts_rank(a.search_tsv, v_kw) end
        -- The name starts with the query: strongest hint of what was meant
        + case when v_has_q and a.search_name like lower(public.f_unaccent(v_q)) || '%' then 1 else 0 end
        as score,
      cd.avg_d as color_dist
    from public.site_pages p
    join public.artifacts a on a.id = p.entity_id
    left join cand on cand.cid = a.id
    -- Closest color of the artifact to each wanted color, computed once
    left join lateral (
      select max(m.d) as worst_d, avg(m.d) as avg_d
      from (
        select min(public.rgb_distance(ic, ac)) as d
        from unnest(v_colors) ic, unnest(a.colors_rgb) ac
        group by ic
      ) m
    ) cd on cardinality(v_colors) > 0
    where p.kind = 'artifact'
      and (not v_has_q or cand.cid is not null)
      and (v_kw is null or a.search_tsv @@ v_kw)
      and (collection_id is null or exists (
        select 1 from public.artifact_collection ax
        where ax.artifact_id = a.id and ax.collection_id = collection_id))
      and (cardinality(v_cats) = 0 or (
        select count(distinct ac.category_id) from public.artifact_category ac
        where ac.artifact_id = a.id and ac.category_id = any (v_cats)
      ) = cardinality(array(select distinct unnest(v_cats))))
      and not exists (
        select 1 from public.artifact_category ac
        where ac.artifact_id = a.id and ac.category_id = any (v_ex_cats))
      -- No colors on the artifact: worst_d is null, so it is left out
      and (cardinality(v_colors) = 0 or cd.worst_d <= 100)
      and not exists (
        select 1 from unnest(v_ex_colors) ic, unnest(a.colors_rgb) ac
        where public.rgb_distance(ic, ac) <= 100)
  ),
  ranked as (
    select h.*, count(*) over () as n
    from hits h
    order by
      case when v_has_q or v_kw is not null then h.score end desc nulls last,
      h.color_dist asc nulls last,
      h.aid desc
    limit v_size offset (v_page - 1) * v_size
  )
  select
    a.id,
    a.name,
    a.short_description,
    a.main_image_url,
    a.artifact_date::text,
    a.location,
    a.author,
    a.colors::text[],
    array(select ac.category_id::bigint from public.artifact_category ac
          where ac.artifact_id = a.id order by ac.category_id),
    r.n
  from ranked r
  join public.artifacts a on a.id = r.aid
  order by
    case when v_has_q or v_kw is not null then r.score end desc nulls last,
    r.color_dist asc nulls last,
    r.aid desc;
end;
$$;

-- --------------------------------------------------------- artifact_cards
-- Card data of published artifacts, in the order asked (/saved). At most 200.
create or replace function public.artifact_cards(ids bigint[])
returns table (
  id bigint,
  name text,
  short_description text,
  main_image_url text,
  artifact_date text,
  location text,
  author text,
  colors text[],
  categories bigint[]
)
language sql
stable
security invoker
set search_path = ''
as $$
  select
    a.id,
    a.name,
    a.short_description,
    a.main_image_url,
    a.artifact_date::text,
    a.location,
    a.author,
    a.colors::text[],
    array(select ac.category_id::bigint from public.artifact_category ac
          where ac.artifact_id = a.id order by ac.category_id)
  from unnest(ids[1:200]) with ordinality as w(wid, ord)
  join public.site_pages p on p.kind = 'artifact' and p.entity_id = w.wid
  join public.artifacts a on a.id = w.wid
  order by w.ord
$$;

-- ----------------------------------------------------- random_artifact_id
create or replace function public.random_artifact_id()
returns bigint
language sql
volatile
security invoker
set search_path = ''
as $$
  select a.id
  from public.site_pages p
  join public.artifacts a on a.id = p.entity_id
  where p.kind = 'artifact'
  order by random()
  limit 1
$$;

-- Public RPCs: callable with the publishable key
revoke execute on function public.search_artifacts(text, text[], bigint[], bigint[], text[], text[], bigint, integer, integer) from public;
revoke execute on function public.artifact_cards(bigint[]) from public;
revoke execute on function public.random_artifact_id() from public;
grant execute on function public.search_artifacts(text, text[], bigint[], bigint[], text[], text[], bigint, integer, integer) to anon, authenticated, service_role;
grant execute on function public.artifact_cards(bigint[]) to anon, authenticated, service_role;
grant execute on function public.random_artifact_id() to anon, authenticated, service_role;
-- Used inside the RPCs above (security invoker: the caller needs EXECUTE),
-- and by the generated columns.
grant execute on function public.f_unaccent(text), public.hex_to_rgb(text[]), public.rgb_distance(integer, integer),
  public._words_query(text, boolean) to anon, authenticated, service_role;
