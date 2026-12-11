#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
docker_local() { docker --host=unix:///var/run/docker.sock "$@"; }
container=$(docker_local run --rm -d --network none -e POSTGRES_HOST_AUTH_METHOD=trust postgres:17-alpine)
trap 'docker_local stop "$container" >/dev/null' EXIT
sql() { docker_local exec -i "$container" psql -X -v ON_ERROR_STOP=1 -U postgres -d "$@"; }
for ((i=0; i<60; i++)); do
  if docker_local exec "$container" sh -c 'test "$(cat /proc/1/comm)" = postgres && pg_isready -U postgres' >/dev/null; then break; fi
  sleep 1
done
reconcile=server/deployment/reconcile-neon-baseline-v2.sql
for db in baseline column_drift check_drift index_drift; do
  sql postgres -c "CREATE DATABASE $db"
  sql "$db" < server/migrations/0001_create_communities.up.sql
  sql "$db" -c "INSERT INTO communities (slug, name, category) VALUES ('fixture', 'Fixture', 'Test')"
done
sql baseline < "$reconcile"
[[ $(sql baseline -Atc 'SELECT version FROM public.schema_migrations') == 0001_create_communities ]]
echo 'Baseline recorded once.'

assert_rejected() {
  local db=$1 component=$2 output
  sql "$db" -c 'CREATE TABLE public.schema_migrations(version text PRIMARY KEY, applied_at timestamptz NOT NULL DEFAULT now())'
  if output=$(sql "$db" < "$reconcile" 2>&1); then
    echo "Expected rejection of $db" >&2
    exit 1
  fi
  if [[ $output != *"Baseline mismatch in communities $component"* ]]; then
    echo "$output" >&2
    exit 1
  fi
  [[ $(sql "$db" -Atc 'SELECT count(*) FROM public.schema_migrations') == 0 ]]
  echo "$db rejected in $component with empty history."
}

sql column_drift -c 'ALTER TABLE public.communities ALTER COLUMN catalog_visibility DROP NOT NULL'
assert_rejected column_drift columns

sql check_drift <<'SQL'
ALTER TABLE public.communities
  DROP CONSTRAINT communities_name_not_blank,
  ADD CONSTRAINT communities_name_not_blank
    CHECK (char_length(btrim(name)) > 1 AND name = btrim(name));
SQL
assert_rejected check_drift constraints

sql index_drift <<'SQL'
DROP INDEX public.communities_public_catalog_order_idx;
CREATE INDEX communities_public_catalog_order_idx
  ON public.communities (name COLLATE "C" DESC, id)
  WHERE status = 'active' AND catalog_visibility = 'listed';
SQL
assert_rejected index_drift indexes
