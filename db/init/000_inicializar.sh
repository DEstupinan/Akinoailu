#!/usr/bin/env bash
set -Eeuo pipefail

psql -X -v ON_ERROR_STOP=1 \
    --username "$POSTGRES_USER" \
    --dbname "$POSTGRES_DB" <<'SQL'
BEGIN;

\i /docker-entrypoint-initdb.d/sql/001_esquema.sql
\i /docker-entrypoint-initdb.d/sql/002_catalogo.sql
\i /docker-entrypoint-initdb.d/sql/003_relaciones.sql

COMMIT;
SQL
