---
name: backend-fastapi
description: Build async Python FastAPI backends with Pydantic v2 validation, structured error handling, CORS, and healthchecks.
---

# Skill: Backend Python FastAPI

## Purpose
Build high-performance, async, type-safe REST APIs with Python FastAPI, Pydantic v2, and structured logging matching `docs/API_CONTRACT.md`.

## Architecture & Conventions
- **Project Layout:**
  ```text
  backend/
  ├── app/
  │   ├── main.py          # FastAPI app, CORS, lifespan, /health
  │   ├── core/config.py   # pydantic-settings BaseSettings (.env)
  │   ├── core/security.py # JWT / Auth dependency verification
  │   ├── api/v1/          # Modular APIRouter files per resource
  │   ├── schemas/         # Pydantic v2 Request/Response models
  │   ├── models/          # DB models (SQLAlchemy / Beanie)
  │   └── services/        # Business logic separated from route handlers
  ├── tests/
  └── pyproject.toml (or requirements.txt)
  ```
- **Validation:** Use Pydantic v2 (`BaseModel`, `Field`, `ConfigDict(from_attributes=True)`) for all inputs and outputs.
- **Async I/O:** Use `async def` endpoints with async DB drivers (`asyncpg` / `motor` / `httpx`). Never block the event loop with synchronous `requests` or `time.sleep`.
- **Error Handling:** Return consistent JSON error payloads (`{"detail": "...", "code": "..."}`) matching `docs/API_CONTRACT.md`.
- **Health & Observability:** Always expose `GET /health` returning `{"status": "ok"}` (plus DB connectivity check for readiness). Configure CORS explicitly from `ALLOWED_ORIGINS` env var—never `allow_origins=["*"]` with `allow_credentials=True`.
