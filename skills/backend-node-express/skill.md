---
name: backend-node-express
description: Build TypeScript Node.js + Express REST APIs with Zod validation, security middleware, and centralized error handling.
---

# Skill: Backend Node.js / Express (TypeScript)

## Purpose
Build clean, modular, type-safe Node.js + Express REST APIs with Zod validation and centralized error handling matching `docs/API_CONTRACT.md`.

## Architecture & Conventions
- **Project Layout:**
  ```text
  backend/
  ├── src/
  │   ├── index.ts          # Server bootstrap & graceful shutdown
  │   ├── app.ts            # Express app, helmet, cors, rate-limit, /health
  │   ├── config/env.ts     # Zod-validated environment variables
  │   ├── middleware/       # auth, validate(zodSchema), errorHandler
  │   ├── routes/           # Express Router modules
  │   ├── controllers/      # Request/response handling
  │   └── services/         # Business logic & DB calls
  ├── tests/
  └── package.json
  ```
- **Validation:** Validate `req.body`, `req.query`, and `req.params` with **Zod** middleware before controllers execute.
- **Security:** Use `helmet`, explicit `cors({ origin: env.ALLOWED_ORIGINS, credentials: true })`, and `express-rate-limit` on auth/public endpoints.
- **Async Error Handling:** Wrap async handlers (or use Express 5) so rejected promises always flow into the central `errorHandler` middleware—never leave unhandled rejections.
- **Healthcheck:** Expose `GET /health` returning `{ status: "ok", uptime: process.uptime() }`.
