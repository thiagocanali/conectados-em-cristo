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
      AND NOT rolcreaterole AND NOT rolinherit AND NOT rolbypassrls AND NOT rolreplication
  ) THEN
    RAISE EXCEPTION 'Unsafe cec_catalog_reader role configuration';
  END IF;
  IF EXISTS (
    SELECT 1 FROM pg_auth_members WHERE member = 'cec_catalog_reader'::regrole
  ) OR EXISTS (
    SELECT 1 FROM pg_class
    WHERE oid = 'public.communities'::regclass AND relowner = 'cec_catalog_reader'::regrole
  ) THEN
    RAISE EXCEPTION 'Catalog reader must neither belong to other roles nor own communities';
  END IF;

  IF EXISTS (
    SELECT 1 FROM pg_policy
    WHERE polrelid = 'public.communities'::regclass
      AND polname <> 'communities_catalog_read'
      AND polpermissive AND polcmd IN ('*', 'r')
      AND (0::oid = ANY(polroles) OR 'cec_catalog_reader'::regrole::oid = ANY(polroles))
  ) THEN
    RAISE EXCEPTION 'Unexpected permissive catalog reader policy';
  END IF;
END $$;

-- Remove both table and column grants previously assigned to PUBLIC or the reader.
-- The migration leaves other roles' ACLs intact.
REVOKE ALL ON TABLE public.communities FROM PUBLIC;
REVOKE ALL PRIVILEGES (id, slug, name, category, description, rules_summary, status,
  catalog_visibility, join_mode, created_at, updated_at)
  ON TABLE public.communities FROM PUBLIC;
REVOKE ALL ON TABLE public.communities FROM cec_catalog_reader;
REVOKE ALL PRIVILEGES (id, slug, name, category, description, rules_summary, status,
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
