---
name: new-project
description: >-
  Scaffold a new stack-specific repository (/new-project) from a prompt, PDF, PPT,
  or interactive choices. Use when the user types /new-project or starts an empty repo.
---

# `/new-project` Workflow

Use this workflow to initialize a brand-new repository—either from an unstructured dump (prompt, `.pdf`, `.ppt`/`.pptx`, `.md`, wireframes) or from interactive stack choices.

## Step 1: Requirement Intake & Stack Confirmation
1. **Scan for Dumped Artifacts:** Run `stack-detector` (Mode 1) to ingest any user prompt, `.pdf`, `.ppt`/`.pptx`, `.docx`, `.md`, or wireframe images in the workspace.
2. **Propose & Confirm Stack:** Present extracted features/entities and ask the user to confirm any unspecified layers:
   - **Frontend Target:** React + Vite + Tailwind + PWA | Next.js App Router + PWA | React Native / Expo
   - **Backend Target:** Python FastAPI | Node.js + Express + TypeScript | Docker Microservices
   - **Database Target:** Supabase / PostgreSQL | MongoDB
   - **UI Design Source:** Google Stitch MCP project/screen ID (optional)

## Step 2: MCP Connection & Auth Preflight Gate
Before scaffolding remote resources or fetching designs:
1. Check `list_plugin_accounts` (for Antigravity-connected MCPs like Stitch, Supabase, GitHub) and verify any local `mcp_config.json` servers needed for the chosen stack.
2. If any required MCP is **not authenticated** or returns an auth error:
   - **STOP** and ask the user to authenticate that specific MCP/plugin in Antigravity (or populate `.env` + re-run `install.ps1`/`install.sh`).
   - Resume once the user confirms.

## Step 3: Create Monorepo Directory Structure
Scaffold clean, isolated directories so parallel agents never collide:
```text
<project-root>/
├── docs/
│   ├── API_CONTRACT.md
│   └── UI_SPEC.md
├── frontend/          # (or mobile/ for React Native)
├── backend/           # (or services/ for microservices)
├── docker-compose.yml # (if containerized)
├── .env.example
├── .gitignore
└── README.md
```

## Step 4: Initialize Stack Tooling & Seed Contracts
Load **only** the selected `skills/*/SKILL.md` files and scaffold:
- **Contracts:** Seed `docs/API_CONTRACT.md` and `docs/UI_SPEC.md` from the ingested prompt/PDF/PPT requirements.
- **Frontend:** Package manifest, Tailwind config, TypeScript config, PWA manifest/icons (if web), typed API client stub.
- **Backend:** Dependency manifest (`pyproject.toml`/`requirements.txt` or `package.json`), `/health` endpoint, CORS config, structured logging, DB connection module.
- **Database:** Initial migration / schema file or Mongoose/Beanie models, plus `.env.example` entries.

## Step 5: Hand Off to `/devorc`
Once the skeleton builds and `/health` responds, automatically proceed to (or prompt the user to run) `/devorc` to implement the full feature set in parallel.
