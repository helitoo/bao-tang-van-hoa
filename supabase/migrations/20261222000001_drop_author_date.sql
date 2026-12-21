-- Drop the old author / artifact_date columns, replaced by original_author,
-- photographer, archive, original_date and publish_date in
-- 20261222000000_split_author_date.sql. Apply AFTER the Vercel deploy and
-- the site Publish that stop reading them. Backup taken first:
--   select id, author, artifact_date from public.artifacts;
-- (search_tsv / search_tsv_vi and admin_save_artifact no longer use them.)
alter table public.artifacts
  drop column if exists author,
  drop column if exists artifact_date;
