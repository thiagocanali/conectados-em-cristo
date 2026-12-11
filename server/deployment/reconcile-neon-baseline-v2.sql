-- Fail-closed baseline reconciliation. Run ONLY on an isolated validation branch.
BEGIN;
SELECT pg_advisory_xact_lock(19088743, 20261111);
CREATE TABLE IF NOT EXISTS public.schema_migrations(version TEXT PRIMARY KEY,applied_at TIMESTAMPTZ NOT NULL DEFAULT now());
SET LOCAL search_path = pg_catalog, pg_temp;
LOCK TABLE public.communities IN ACCESS SHARE MODE;

-- Mirror migration 0001 in the temporary schema. PostgreSQL resolves and
-- deparses both contracts on the same server, including casts and collations.
CREATE TEMP TABLE communities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  slug VARCHAR(80) NOT NULL UNIQUE,
  name VARCHAR(100) NOT NULL,
  category VARCHAR(60) NOT NULL,
  description VARCHAR(300) NOT NULL DEFAULT '',
  rules_summary VARCHAR(1200) NOT NULL DEFAULT '',
  status VARCHAR(16) NOT NULL DEFAULT 'draft',
  catalog_visibility VARCHAR(16) NOT NULL DEFAULT 'unlisted',
  join_mode VARCHAR(16) NOT NULL DEFAULT 'approval',
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),

  CONSTRAINT communities_slug_format
    CHECK (slug ~ '^[a-z0-9]+(-[a-z0-9]+)*$'),
  CONSTRAINT communities_name_not_blank
    CHECK (char_length(btrim(name)) > 0 AND name = btrim(name)),
  CONSTRAINT communities_category_not_blank
    CHECK (char_length(btrim(category)) > 0 AND category = btrim(category)),
  CONSTRAINT communities_status_valid
    CHECK (status IN ('draft', 'active', 'paused', 'archived')),
  CONSTRAINT communities_catalog_visibility_valid
    CHECK (catalog_visibility IN ('listed', 'unlisted')),
  CONSTRAINT communities_join_mode_valid
    CHECK (join_mode IN ('open', 'approval'))
) ON COMMIT DROP;

CREATE INDEX communities_public_catalog_order_idx
  ON pg_temp.communities (name COLLATE "C", id)
  WHERE status = 'active' AND catalog_visibility = 'listed';

DO $body$
DECLARE
  relation_id regclass;
  expected jsonb;
  actual jsonb;
  component text;
BEGIN
  FOREACH relation_id IN ARRAY ARRAY['pg_temp.communities'::regclass, 'public.communities'::regclass]
  LOOP
    SELECT jsonb_build_object(
      'columns', (
        SELECT jsonb_agg(jsonb_build_array(a.attname, a.atttypid, a.atttypmod,
                 a.attnotnull, a.attcollation, a.attidentity, a.attgenerated,
                 pg_get_expr(d.adbin, d.adrelid)) ORDER BY a.attnum)
        FROM pg_attribute a
        LEFT JOIN pg_attrdef d ON (d.adrelid, d.adnum) = (a.attrelid, a.attnum)
        WHERE a.attrelid = relation_id AND a.attnum > 0 AND NOT a.attisdropped
      ),
      'constraints', (
        SELECT jsonb_object_agg(c.conname, jsonb_build_array(
                 pg_get_constraintdef(c.oid), c.convalidated))
        FROM pg_constraint c WHERE c.conrelid = relation_id
      ),
      'indexes', (
        SELECT jsonb_object_agg(idx.relname, jsonb_build_array(
                 idx.relam, i.indisunique, i.indisprimary, i.indisvalid, i.indisready,
                 i.indislive, i.indnkeyatts, i.indclass, i.indcollation, i.indoption,
                 (SELECT jsonb_agg(pg_get_indexdef(idx.oid, pos, false) ORDER BY pos)
                  FROM generate_series(1, i.indnatts) pos),
                 pg_get_expr(i.indpred, i.indrelid)))
        FROM pg_index i JOIN pg_class idx ON idx.oid = i.indexrelid
        WHERE i.indrelid = relation_id
      )
    ) INTO actual;
    IF expected IS NULL THEN
      expected := actual;
    ELSE
      FOREACH component IN ARRAY ARRAY['columns', 'constraints', 'indexes'] LOOP
        IF actual -> component IS DISTINCT FROM expected -> component THEN
          RAISE EXCEPTION 'Baseline mismatch in communities %', component;
        END IF;
      END LOOP;
    END IF;
  END LOOP;
  IF EXISTS (SELECT 1 FROM public.schema_migrations) THEN
    RAISE EXCEPTION 'Migration history is not empty';
  END IF;
END $body$;
INSERT INTO public.schema_migrations(version) VALUES('0001_create_communities');
COMMIT;
