---
name: db-supabase-postgres
description: Design PostgreSQL and Supabase schemas, migrations, indexes, and Row-Level Security policies via Supabase MCP.
---

# Skill: Database — Supabase & PostgreSQL

## Purpose
Design, migrate, and secure relational schemas in PostgreSQL / Supabase using the **Supabase MCP** server (`supabase`) and SQL best practices.

## Schema & Migration Rules
- **Migrations First:** Store all schema changes as ordered SQL migration files (`supabase/migrations/<timestamp>_<name>.sql` or Alembic revisions)—never make ad-hoc production console edits.
- **Primary Keys & Types:** Prefer `uuid` (`gen_random_uuid()`) or `bigint generated always as identity`, `timestamptz` for all timestamps (`created_at`, `updated_at`), and `text` over arbitrary `varchar(n)` unless a strict length constraint is required.
- **Indexes:** Index all foreign keys and frequent `WHERE` / `ORDER BY` / `JOIN` columns.
- **Row-Level Security (RLS):**
  - Enable RLS (`ALTER TABLE ... ENABLE ROW LEVEL SECURITY;`) on every user-facing Supabase table.
  - Write explicit `SELECT`, `INSERT`, `UPDATE`, `DELETE` policies using `(select auth.uid())` so queries remain fast and tenant-isolated.
- **MCP Usage:** Use Supabase MCP tools to inspect existing tables, apply migrations, generate TypeScript types (`generate_typescript_types`), and run security/performance advisors after schema changes.
