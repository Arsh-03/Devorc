---
name: stack-detector
description: Detect the repository tech stack or ingest raw prompts, PDFs, PPTs, and wireframes on a fresh start before loading implementation skills.
---

# Skill: Dynamic Stack Detector & Requirement Intake

## Purpose
Quickly identify the repository's technology stack—or ingest raw requirement dumps (prompts, PDFs, PPTs, Docs, images) on a fresh start—before loading implementation skills or writing code.

## Mode 1: Fresh-Start Document & Prompt Intake
If no source code exists yet (or new requirement files were dropped into the workspace):
1. **Discover Artifacts:** Check the workspace root and `/docs` for:
   - `*.pdf`, `*.ppt`, `*.pptx`, `*.docx`, `*.md`, `*.txt`
   - Wireframe/design images (`*.png`, `*.jpg`, `*.webp`)
2. **Extract Content:**
   - Use `read_file` directly for `.md`, `.txt`, `.pdf`, and images.
   - For `.ppt`/`.pptx` or `.docx`, run a quick Python snippet (`python-pptx` / `zipfile` XML extraction) to dump all slide titles, bullet text, tables, and speaker notes.
3. **Synthesize & Propose:**
   - Summarize extracted features, user roles, screens, data models, and any mentioned tech preferences.
   - If the stack is not specified in the prompt/files, propose a default stack and ask the user to confirm (Frontend, Backend, DB).
   - Once confirmed, feed the extracted requirements directly into `docs/API_CONTRACT.md` and `docs/UI_SPEC.md`.

## Mode 2: Existing Codebase Detection Checklist
Inspect the workspace root and immediate subdirectories (`/frontend`, `/mobile`, `/backend`, `/services`, `/apps/*`):

1. **Frontend / Mobile**
   - `app.json` + `react-native` or `expo` in `package.json` -> Load `skills/mobile-react-native/skill.md`
   - `next.config.*` or `vite.config.*` or `react-dom` in `package.json` -> Load `skills/frontend-react-pwa/skill.md`
   - Also load `skills/stitch-ui/skill.md` whenever UI screens are being built or updated.

2. **Backend**
   - `requirements.txt` or `pyproject.toml` containing `fastapi` -> Load `skills/backend-fastapi/skill.md`
   - `package.json` containing `express`, `fastify`, or `nestjs` -> Load `skills/backend-node-express/skill.md`
   - `docker-compose.yml`, multiple `Dockerfile`s, or `/services/*` -> Also load `skills/microservices-docker/skill.md`

3. **Database**
   - `supabase/` directory, `@supabase/supabase-js`, `psycopg`, `asyncpg`, `sqlalchemy`, or `alembic` -> Load `skills/db-supabase-postgres/skill.md`
   - `mongoose`, `pymongo`, `motor`, or `beanie` -> Load `skills/db-mongodb/skill.md`

4. **SEO & QA**
   - Web / PWA / Next.js / Vite project -> Load `skills/seo-technical-content/skill.md` and `skills/qa-browser-auditor/skill.md`
   - Native React Native mobile-only project -> **Skip** `seo-technical-content` (unless Expo Web / web target is explicitly enabled).

## Output Format
Before proceeding, summarize:
1. Extracted requirements (if fresh start) or detected stack markers (3–5 bullets).
2. The exact `skills/*/skill.md` files being loaded.
3. Required MCP servers (e.g., Stitch, Supabase, MongoDB, GitHub, Playwright) so the **MCP Auth Preflight Gate** can run next.
