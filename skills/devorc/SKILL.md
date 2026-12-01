---
name: devorc
description: >-
  Contract-first parallel multi-agent orchestration workflow (/devorc) for full-stack
  features and applications. Use when the user types /devorc or asks to build/orchestrate
  a multi-layer app from a prompt, PDF, PPT, or existing codebase.
---

# `/devorc` Workflow

Execute this workflow when building a new feature or full-stack application across frontend, backend, database, and QA layers.

## Step 1: Intake, Stack Detection & Skill Loading
1. Run `stack-detector` against the workspace root (ingesting any `.pdf`, `.ppt`/`.pptx`, `.md`, or prompt requirements if starting fresh).
2. Confirm any missing stack choices with the user (Frontend, Backend, DB).
3. Load **only** the relevant `skills/*/SKILL.md` files for the confirmed stack.

## Step 2: MCP Connection & Auth Preflight Gate
Before generating designs or provisioning databases:
1. Check `list_plugin_accounts` and verify connectivity for every required MCP (**Stitch**, **Supabase**, **MongoDB**, **GitHub**, **Playwright**).
2. If any required MCP is unauthenticated or fails an auth probe:
   - **Pause and prompt the user** to sign in / reconnect that MCP in Antigravity (or update `.env` and re-run the installer).
   - Do **not** proceed with mocked/guessed remote state or silent fallbacks for unauthenticated MCPs.

## Step 3: Contract-First Design (Blocking Gate)
Create or update the two canonical contract files before spawning parallel workers:
1. **`docs/API_CONTRACT.md`**:
   - Base URL, authentication scheme (JWT / Supabase Auth / Session)
   - Endpoints table (`METHOD /path`, auth required, purpose)
   - Request/Response JSON schemas & error payload format
   - Database entity/collection schemas and relationships
2. **`docs/UI_SPEC.md`**:
   - Route/screen map and navigation flow
   - Stitch MCP project/screen references (if using Google Stitch)
   - Design tokens (colors, typography, spacing) and component states (loading, empty, error)

## Step 4: Spawn Isolated Parallel Subagents
Launch subagents in isolated Git worktrees (`Workspace: "branch"`) or strictly disjoint directories (`/frontend` or `/mobile`, `/backend`, `/services`):

- **Agent A — Frontend / Mobile** (Directory: `/frontend` or `/mobile`)
  - Skills: `stitch-ui` + `frontend-react-pwa` (or `mobile-react-native`)
  - Tasks: Query Google Stitch MCP for screen designs, implement responsive components, and wire typed API client with mock fallback matching `docs/API_CONTRACT.md`.

- **Agent B — Backend / Database** (Directory: `/backend`, `/services`)
  - Skills: `backend-fastapi` (or `backend-node-express`) + `db-supabase-postgres` (or `db-mongodb`) + `microservices-docker` (if applicable)
  - Tasks: Implement database schemas/migrations, API routes, validation, healthchecks, and Docker/Compose configuration matching `docs/API_CONTRACT.md`.

- **Agent C — SEO & QA** (**Web / PWA only**; skip for native React Native)
  - Skills: `seo-technical-content` + `qa-browser-auditor`
  - Tasks: Audit semantic HTML, `H1`–`H3` hierarchy, JSON-LD `Schema.org`, Open Graph, `sitemap.xml`, `robots.txt`, and PWA manifest/service worker.

## Step 5: Integration & Verification Loop
1. Merge/integrate worktrees or directories and connect Frontend to the live Backend API.
2. Start the full stack locally (e.g., `docker compose up` or dev servers).
3. Run **Agent C** using **Playwright / Browser MCP** to:
   - Crawl all routes, test forms/auth/CRUD flows, and check console/network logs.
   - Verify SEO tags, JSON-LD, and Lighthouse/Core Web Vitals targets.
4. Fix any detected errors and re-verify until all checks pass cleanly.
