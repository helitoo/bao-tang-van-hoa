-- Simpler static site bookkeeping: no publish history in the database.
--
-- Cloudflare Pages already uploads only the files whose content changed, so
-- "republish only what changed" needs no table here. The three tables added
-- by 20261218000000_static_site.sql were never written to (still empty) and
-- are dropped. The public RPCs now filter with public_artifacts_v (the same
-- "public artifact" rule as the site build) instead of site_pages.

drop function if exists public.search_artifacts(text, text[], bigint[], bigint[], text[], text[], bigint, integer, integer);
drop function if exists public.artifact_cards(bigint[]);
drop function if exists public.random_artifact_id();

drop table if exists public.release_pages;
drop table if exists public.site_pages;
drop table if exists public.releases;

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
    from public.public_artifacts_v p
    join public.artifacts a on a.id = p.id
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
    where (not v_has_q or cand.cid is not null)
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
-- Card data of public artifacts, in the order asked (/saved). At most 200.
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
  join public.public_artifacts_v p on p.id = w.wid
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
  from public.public_artifacts_v p
  join public.artifacts a on a.id = p.id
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
