-- Run over a fresh connection as the dedicated catalog login in staging.
-- Run verify-neon-catalog-security.sql separately using an administrative connection.
BEGIN READ ONLY;

DO $$
DECLARE
  catalog constant regclass := 'public.communities'::regclass;
  projection constant name[] := ARRAY[
    'id', 'slug', 'name', 'category', 'description', 'rules_summary',
    'join_mode', 'status', 'catalog_visibility'
  ]::name[];
BEGIN
  IF current_user <> session_user OR current_user = 'cec_catalog_reader'
    OR NOT EXISTS (
      SELECT FROM pg_roles
      WHERE rolname = session_user AND rolcanlogin
        AND NOT rolsuper AND NOT rolbypassrls AND NOT rolcreaterole
        AND NOT rolcreatedb AND NOT rolreplication
    )
    OR NOT pg_has_role(session_user, 'cec_catalog_reader', 'USAGE')
    OR EXISTS (SELECT FROM pg_class WHERE oid = catalog AND relowner = session_user::regrole)
    OR NOT row_security_active(catalog) THEN
    RAISE EXCEPTION 'Connect directly as the restricted catalog login with RLS active';
  END IF;

  IF has_table_privilege(catalog, 'SELECT,DELETE,TRUNCATE,TRIGGER')
    OR has_any_column_privilege(catalog, 'INSERT,UPDATE,REFERENCES')
    OR EXISTS (
      SELECT FROM pg_attribute
      WHERE attrelid = catalog AND attnum > 0 AND NOT attisdropped
        AND has_column_privilege(catalog, attnum, 'SELECT') <> (attname = ANY(projection))
    ) THEN
    RAISE EXCEPTION 'Catalog login grants do not match the read-only projection';
  END IF;

  IF EXISTS (
    SELECT FROM public.communities
    WHERE status IS DISTINCT FROM 'active' OR catalog_visibility IS DISTINCT FROM 'listed'
  ) THEN
    RAISE EXCEPTION 'Catalog login sees rows outside the public policy';
  END IF;
END $$;

SELECT session_user AS login, current_user AS effective_role, count(*) AS visible_rows
FROM public.communities;

COMMIT;
