-- Drop the multilingual search keywords (admin "Tokenize"): the site is
-- Vietnamese only now. Back up first:
--   select id, keywords_i18n, keywords_hash from public.artifacts;
-- Apply AFTER the Vercel deploy that stops reading these columns.

-- ------------------------------------------------- admin_save_artifact(p)
-- As in 20261201000000_optimistic_locking.sql, without keywords_i18n / keywords_hash.
create or replace function public.admin_save_artifact(p jsonb)
returns bigint
language plpgsql
security definer
set search_path = ''
as $$
declare
  r public.artifacts;
  v_id bigint := nullif(p->>'id', '')::bigint;
  v_ids bigint[];
begin
  -- Casts every field (text[], numeric[], enum status...) to the column type
  r := jsonb_populate_record(null::public.artifacts, p);

  -- Lock the row and make sure nobody changed it since the admin loaded it
  if v_id is not null
     and nullif(p->>'expected_updated_at', '') is not null
     and not coalesce((p->>'force')::boolean, false) then
    perform 1 from public.artifacts
      where id = v_id and updated_at = (p->>'expected_updated_at')::timestamptz
      for update;
    if not found and exists (select 1 from public.artifacts where id = v_id) then
      raise exception 'Artifact % was changed by someone else after you opened it', v_id
        using errcode = 'PT409';
    end if;
  end if;

  if v_id is null then
    insert into public.artifacts (
      name, short_description, description, main_image_url,
      supporting_image_urls, author, contributor, artifact_date,
      location, coordinates, colors, status
    ) values (
      r.name, r.short_description, r.description, r.main_image_url,
      r.supporting_image_urls, r.author, r.contributor, r.artifact_date,
      r.location, r.coordinates, r.colors, r.status
    )
    returning id into v_id;
  else
    update public.artifacts set
      name = r.name,
      short_description = r.short_description,
      description = r.description,
      main_image_url = r.main_image_url,
      supporting_image_urls = r.supporting_image_urls,
      author = r.author,
      contributor = r.contributor,
      artifact_date = r.artifact_date,
      location = r.location,
      coordinates = r.coordinates,
      colors = r.colors,
      status = r.status
    where id = v_id;
    if not found then
      raise exception 'Artifact % not found', v_id;
    end if;
  end if;

  if p ? 'category_ids' then
    v_ids := array(select distinct jsonb_array_elements_text(p->'category_ids')::bigint);
    delete from public.artifact_category
      where artifact_id = v_id and category_id <> all (v_ids);
    insert into public.artifact_category (artifact_id, category_id)
      select v_id, c from unnest(v_ids) as c
      where not exists (
        select 1 from public.artifact_category ac
        where ac.artifact_id = v_id and ac.category_id = c
      );
  end if;

  if p ? 'collection_ids' then
    v_ids := array(select distinct jsonb_array_elements_text(p->'collection_ids')::bigint);
    delete from public.artifact_collection
      where artifact_id = v_id and collection_id <> all (v_ids);
    insert into public.artifact_collection (artifact_id, collection_id)
      select v_id, c from unnest(v_ids) as c
      where not exists (
        select 1 from public.artifact_collection ac
        where ac.artifact_id = v_id and ac.collection_id = c
      );
  end if;

  return v_id;
end;
$$;

revoke execute on function public.admin_save_artifact(jsonb) from public, anon, authenticated;
grant execute on function public.admin_save_artifact(jsonb) to service_role;

-- ------------------------------------------------------------- columns
alter table public.artifacts
  drop constraint if exists artifacts_keywords_i18n_is_object,
  drop column if exists keywords_i18n,
  drop column if exists keywords_hash;
