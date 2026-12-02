-- Neon catalog hardening; apply only after the 0001 baseline is verified.
-- Run in an authorized isolated environment first. This file does not perform a cutover.
BEGIN;

DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'cec_catalog_reader') THEN
    CREATE ROLE cec_catalog_reader NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOINHERIT NOBYPASSRLS;
  END IF;
END $$;

-- Never silently trust a pre-existing role that happens to have the expected name.
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_roles
    WHERE rolname = 'cec_catalog_reader'
      AND NOT rolcanlogin AND NOT rolsuper AND NOT rolcreatedb
      AND NOT rolcreaterole AND NOT rolinherit AND NOT rolbypassrls
  ) THEN
    RAISE EXCEPTION 'Unsafe cec_catalog_reader role configuration';
  END IF;
END $$;

-- Table grants alone do not revoke column-level SELECT inherited from earlier rollouts.
-- Fail closed if PUBLIC still has table or column privileges: never rewrite
-- unrelated existing roles' grants without an independently reviewed migration.
REVOKE ALL ON TABLE public.communities FROM PUBLIC;
REVOKE SELECT (id, slug, name, category, description, rules_summary, status,
  catalog_visibility, join_mode, created_at, updated_at)
  ON TABLE public.communities FROM PUBLIC;
REVOKE ALL ON TABLE public.communities FROM cec_catalog_reader;
REVOKE SELECT (id, slug, name, category, description, rules_summary, status,
  catalog_visibility, join_mode, created_at, updated_at)
  ON TABLE public.communities FROM cec_catalog_reader;

GRANT USAGE ON SCHEMA public TO cec_catalog_reader;
GRANT SELECT (id, slug, name, category, description, rules_summary, join_mode, status, catalog_visibility)
  ON public.communities TO cec_catalog_reader;
ALTER TABLE public.communities ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.communities FORCE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS communities_catalog_read ON public.communities;
CREATE POLICY communities_catalog_read ON public.communities
  FOR SELECT TO cec_catalog_reader
  USING (status = 'active' AND catalog_visibility = 'listed');

COMMIT;
