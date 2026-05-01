#!/bin/bash
###############################################################################
#
# Postgres init script — runs once on first container boot.
# Creates a separate database for each Zylos service that uses Postgres.
#
###############################################################################

set -euo pipefail

# Each Zylos service that uses Postgres gets its OWN database.
# This enforces the database-per-service principle even in local dev.
SERVICE_DATABASES=(
  "zylos_order"
  "zylos_payment"
  "zylos_inventory"
  "zylos_identity"
  "zylos_audit"
  "zylos_checkout"
  "zylos_returns"
  "zylos_loyalty"
  "zylos_seller"
)

echo "[zylos-init] Creating per-service databases..."

for db in "${SERVICE_DATABASES[@]}"; do
  echo "  - ${db}"
  psql -v ON_ERROR_STOP=1 --username "${POSTGRES_USER}" --dbname postgres <<-SQL
    SELECT 'CREATE DATABASE ${db}' WHERE NOT EXISTS (
      SELECT FROM pg_database WHERE datname = '${db}'
    )\gexec
SQL
done

echo "[zylos-init] Done."
