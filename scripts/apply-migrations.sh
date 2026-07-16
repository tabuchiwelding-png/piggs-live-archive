#!/usr/bin/env bash
set -e
# start postgres (requires docker-compose)
( cd database && docker-compose up -d )

echo "Waiting for postgres to be ready..."
# Wait for pg
for i in {1..30}; do
  docker-compose -f database/docker-compose.yml exec -T db pg_isready -U piggs -d piggs_live && break || sleep 1
done

echo "Applying prisma migrations (if prisma installed locally)"
# This script assumes prisma CLI is available in PATH
prisma migrate deploy --schema=database/prisma/schema.prisma || true

echo "Migrations applied (or skipped)"
