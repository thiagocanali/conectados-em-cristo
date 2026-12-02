-- Run after 0002_neon_catalog_security.sql, using an administrative
-- read-only SQL session. All booleans should be true.
SELECT
  EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'cec_catalog_reader'
          AND NOT rolcanlogin AND NOT rolsuper AND NOT rolcreatedb
          AND NOT rolcreaterole AND NOT rolinherit AND NOT rolbypassrls AND NOT rolreplication) AS reader_is_nonlogin_and_nonbypass,
  (SELECT relrowsecurity AND relforcerowsecurity
   FROM pg_class WHERE oid = 'public.communities'::regclass) AS rls_enabled_and_forced,
  EXISTS (SELECT 1 FROM pg_policies
          WHERE schemaname = 'public' AND tablename = 'communities'
            AND policyname = 'communities_catalog_read'
            AND cmd = 'SELECT' AND 'cec_catalog_reader' = ANY(roles)) AS catalog_select_policy_present,
  -- SELECT is granted per column, so has_table_privilege(..., 'SELECT')
  -- is false even when the intended catalog projection is readable.
  (SELECT bool_and(has_column_privilege('cec_catalog_reader', 'public.communities', column_name, 'SELECT'))
   FROM unnest(ARRAY[
     'id', 'slug', 'name', 'category', 'description', 'rules_summary',
     'join_mode', 'status', 'catalog_visibility'
   ]) AS permitted(column_name)) AS reader_can_select_catalog_columns,
  NOT has_table_privilege('cec_catalog_reader', 'public.communities', 'INSERT') AS reader_cannot_insert,
  NOT has_table_privilege('cec_catalog_reader', 'public.communities', 'UPDATE') AS reader_cannot_update,
  NOT has_table_privilege('cec_catalog_reader', 'public.communities', 'DELETE') AS reader_cannot_delete,
  NOT has_column_privilege('cec_catalog_reader', 'public.communities', 'created_at', 'SELECT') AS reader_cannot_read_private_column,
  NOT has_column_privilege('cec_catalog_reader', 'public.communities', 'updated_at', 'SELECT') AS reader_cannot_read_updated_at,
  NOT has_table_privilege(0::oid, 'public.communities', 'SELECT') AS public_cannot_read_catalog,
  (SELECT bool_and(NOT has_column_privilege(0::oid, 'public.communities', col, 'SELECT'))
   FROM unnest(ARRAY['id','slug','name','category','description','rules_summary',
                     'status','catalog_visibility','join_mode','created_at','updated_at']) AS col
  ) AS public_cannot_read_any_column,
  NOT has_table_privilege('cec_catalog_reader', 'public.communities', 'TRUNCATE') AS reader_cannot_truncate,
  NOT has_any_column_privilege('cec_catalog_reader', 'public.communities', 'INSERT, UPDATE, REFERENCES')
    AS reader_cannot_write_or_reference_any_column,
  NOT has_any_column_privilege(0::oid, 'public.communities', 'INSERT, UPDATE, REFERENCES')
    AS public_cannot_write_or_reference_any_column,
  NOT EXISTS (SELECT 1 FROM pg_auth_members WHERE member = 'cec_catalog_reader'::regrole)
    AS reader_has_no_role_memberships,
  NOT EXISTS (SELECT 1 FROM pg_class WHERE oid = 'public.communities'::regclass
              AND relowner = 'cec_catalog_reader'::regrole) AS reader_does_not_own_table,
  NOT EXISTS (
    SELECT 1 FROM pg_policy
    WHERE polrelid = 'public.communities'::regclass
      AND polname <> 'communities_catalog_read'
      AND polpermissive AND polcmd IN ('*', 'r')
      AND (0::oid = ANY(polroles) OR 'cec_catalog_reader'::regrole::oid = ANY(polroles))
  ) AS no_other_permissive_reader_policy;
