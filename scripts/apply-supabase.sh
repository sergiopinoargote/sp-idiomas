#!/usr/bin/env bash
# Aplica en Supabase el esquema, los datos, la migración de gamificación y sus pruebas.
#
# Uso (desde la raíz del proyecto):
#   SUPABASE_DB_URL='postgresql://postgres.[ref]:[contraseña]@[host]:5432/postgres' ./scripts/apply-supabase.sh
#
# La cadena de conexión está en el panel de Supabase: botón «Connect» → «Session pooler».
# Contiene la contraseña de la base de datos: no la guardes en ningún archivo del proyecto.
# Se puede ejecutar más de una vez: nada se duplica.
set -euo pipefail

if [[ -z "${SUPABASE_DB_URL:-}" ]]; then
  echo "Falta la variable SUPABASE_DB_URL con la cadena de conexión de Supabase." >&2
  exit 1
fi
if ! command -v psql >/dev/null 2>&1; then
  echo "No se encontró psql. Instálalo (por ejemplo: brew install libpq) o usa el SQL Editor." >&2
  exit 1
fi

cd "$(dirname "$0")/.."

run() {
  echo "→ $1"
  psql "$SUPABASE_DB_URL" --quiet --set ON_ERROR_STOP=1 --file "$1" >/dev/null
}

run database/schema.sql
for seed in database/seed/seed-content-*.sql; do
  run "$seed"
done
run database/migrations/001_gamification.sql

echo "→ database/tests/gamification.test.sql"
psql "$SUPABASE_DB_URL" --quiet --tuples-only --set ON_ERROR_STOP=1 --file database/tests/gamification.test.sql

echo "Listo: base de datos preparada."
