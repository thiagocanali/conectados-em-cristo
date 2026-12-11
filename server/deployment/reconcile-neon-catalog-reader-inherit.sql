-- Apply only in explicitly authorized staging after confirming the branch.
-- Rollback of an applied change: ALTER ROLE cec_catalog_reader INHERIT;
BEGIN;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT FROM pg_roles
    WHERE rolname = 'cec_catalog_reader'
      AND NOT (rolcanlogin OR rolsuper OR rolcreatedb OR rolcreaterole
               OR rolbypassrls OR rolreplication)
  ) THEN
    RAISE EXCEPTION 'Catalog reader absent or has unsafe attributes';
  END IF;
  IF EXISTS (SELECT FROM pg_auth_members WHERE member = 'cec_catalog_reader'::regrole)
    OR EXISTS (
      SELECT FROM pg_class
      WHERE oid = 'public.communities'::regclass AND relowner = 'cec_catalog_reader'::regrole
    ) THEN
    RAISE EXCEPTION 'Catalog reader has parent memberships or owns communities';
  END IF;
  ALTER ROLE cec_catalog_reader NOINHERIT;
END $$;

COMMIT;
