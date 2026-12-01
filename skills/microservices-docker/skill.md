---
name: microservices-docker
description: Containerize multi-service architectures with multi-stage Dockerfiles, healthchecks, and docker-compose orchestration.
---

# Skill: Microservices & Docker Orchestration

## Purpose
Containerize services cleanly for local development and production parity using multi-stage Dockerfiles and `docker-compose.yml`.

## Containerization Rules
- **Multi-stage `Dockerfile`s:** Separate builder/dependency stages from slim runtime images (`node:20-alpine`, `python:3.12-slim`) to keep image sizes small and attack surface minimal.
- **Non-root User:** Run application processes as a dedicated non-root user (`USER appuser`) in production stages.
- **`.dockerignore`:** Exclude `node_modules`, `.venv`, `.git`, `.env`, `dist`, and `__pycache__`.

## `docker-compose.yml` Standards
- Define explicit internal bridge networks (e.g., `app-network`) and named volumes for persistent DB state.
- Add `healthcheck` directives on every database, cache, and API service; use `depends_on: condition: service_healthy` so dependent services start cleanly.
- Inject configuration via `env_file: .env` or explicit `${VAR}` references—never hardcode secrets in `Dockerfile` or `docker-compose.yml`.
- Expose an API gateway or reverse proxy (Nginx / Traefik / Caddy) when multiple backend services share a single origin.
