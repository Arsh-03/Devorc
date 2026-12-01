---
name: db-mongodb
description: Design MongoDB schemas, compound indexes, and connection pools via MongoDB MCP, Mongoose, or Motor/Beanie.
---

# Skill: Database — MongoDB (Atlas / Mongoose / Motor)

## Purpose
Design, index, and query MongoDB collections cleanly using the **MongoDB MCP** server (`mongodb`), Mongoose (Node.js), or Motor/Beanie (Python FastAPI).

## Schema & Modeling Rules
- **Embed vs. Reference:** Embed bounded, tightly-coupled subdocuments (e.g., address, line items); reference unbounded or independently queried entities (`ObjectId` refs).
- **Strict Schemas & Validation:** Enforce schemas at the application layer (Mongoose `Schema` with `timestamps: true` or Beanie `Document` + Pydantic) and optionally via MongoDB JSON Schema `$jsonSchema` validators.
- **Indexes:** Define compound and unique indexes explicitly on query predicates, sort fields, and TTL fields (`expireAfterSeconds`). Avoid unindexed collection scans on large collections.
- **Connection Pooling:** Reuse a single client/connection pool across the app lifecycle; configure `serverSelectionTimeoutMS` and `maxPoolSize` appropriately.
- **MCP Usage:** Use MongoDB MCP tools to inspect collections, validate index coverage, and verify sample documents against `docs/API_CONTRACT.md`.
