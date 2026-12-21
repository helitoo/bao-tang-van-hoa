-- Nhà Mạc (1527–1677) is TK 16 - 17, not TK 15 as in the backfill of
-- 20261222000000_split_author_date.sql (eraDate in lib/consts/categories.ts
-- is fixed in the same PR). Only the two artifacts whose original_date is
-- still that auto value change; typed dates (e.g. 1590) are kept.
update public.artifacts set original_date = 'TK 15 - 17'
  where id = 343 and original_date = 'TK 15 - 16'; -- Mạc + Lê sơ
update public.artifacts set original_date = 'TK 16 - 17'
  where id = 809 and original_date = 'TK 15';
