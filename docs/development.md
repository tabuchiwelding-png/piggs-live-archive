# Developer setup and running

This document explains how to run the project locally in Phase 1.

Prerequisites:
- Node.js (18+)
- pnpm
- Docker (for PostgreSQL)

1. Install dependencies

  pnpm install

2. Start database

  cd database
  docker-compose up -d

3. Apply migrations

  pnpm run migrate:up

4. Run backend

  pnpm --filter backend dev

5. Run frontend

  pnpm --filter frontend dev

Notes:
- DATABASE_URL should be set in environment before running prisma commands. Example:
  export DATABASE_URL="postgresql://piggs:piggs@localhost:5432/piggs_live?schema=public"
