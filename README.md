# Devorc — Global AI Agent Orchestration Kit

A portable, Git-backed global configuration kit for Antigravity / Gemini AI coding agents. It installs `GEMINI.md`, modular `skills/`, slash-command `workflows/` (`/devorc`, `/new-project`), and an environment-rendered `mcp_config.json` into `~/.gemini/antigravity/` on Windows, macOS, and Linux.

## Repository Structure

```text
.
├── .env.example                 # API key placeholders (copy to .env, never commit)
├── .gitignore                   # Excludes .env and generated mcp_config.json
├── GEMINI.md                    # Global Orchestrator brain & routing rules
├── README.md                    # Setup and update guide
├── install.ps1                  # Windows PowerShell installer
├── install.sh                   # macOS / Linux / Git Bash installer
├── mcp_config.template.json     # MCP server template (Stitch, Supabase, MongoDB, GitHub, Playwright)
├── workflows/
│   ├── devorc.md                # /devorc contract-first parallel execution
│   └── new-project.md           # /new-project stack scaffolding workflow
└── skills/
    ├── backend-fastapi/skill.md
    ├── backend-node-express/skill.md
    ├── db-mongodb/skill.md
    ├── db-supabase-postgres/skill.md
    ├── frontend-react-pwa/skill.md
    ├── microservices-docker/skill.md
    ├── mobile-react-native/skill.md
    ├── qa-browser-auditor/skill.md
    ├── seo-technical-content/skill.md
    ├── stack-detector/skill.md
    └── stitch-ui/skill.md
```

## Prerequisites

- **Git** (`git`)
- **Node.js & npx** (`node`, `npx` v18+) for MCP servers

## First-Time Installation

### macOS / Linux / Git Bash

```bash
git clone https://github.com/Arsh-03/Devorc.git ~/devorc
cd ~/devorc
chmod +x install.sh
./install.sh
```

1. Edit `.env` with your real API keys (`STITCH_API_KEY`, `SUPABASE_ACCESS_TOKEN`, `SUPABASE_PROJECT_REF`, `MDB_MCP_CONNECTION_STRING`, `GITHUB_PERSONAL_ACCESS_TOKEN`).
2. Re-run `./install.sh` to inject your keys into `~/.gemini/antigravity/mcp_config.json`.
   - Pass `--copy` if you prefer copying files instead of symlinking.

### Windows (PowerShell)

```powershell
git clone https://github.com/Arsh-03/Devorc.git "$HOME\devorc"
cd "$HOME\devorc"
.\install.ps1
```

1. Edit `.env` with your real API keys.
2. Re-run `.\install.ps1` to render `$env:USERPROFILE\.gemini\antigravity\mcp_config.json`.
   - Pass `-Copy` if you prefer copying files instead of junctions/symlinks.

## MCP Authentication: Antigravity Plugins vs. `.env`

- **Connected Antigravity MCPs / Plugins:** If you already connected **Stitch**, **Supabase**, **GitHub**, etc. inside Antigravity's Plugins / MCP Manager, the agent automatically uses those authenticated connections without needing duplicate keys in `.env`.
- **Portable `.env` + `mcp_config.json`:** Use `.env` for standalone/local MCP servers (such as MongoDB or custom PATs) that you want synced across machines.
- **Auth Preflight Gate:** Before running `/new-project` or `/devorc`, the agent checks which required MCPs are authenticated and will pause and prompt you to sign in if any connection is missing or expired.

## Updating on Any Machine

Because `install.sh` and `install.ps1` symlink/junction `GEMINI.md`, `skills/`, and `workflows/` by default:

```bash
cd ~/devorc
git pull
```

If `mcp_config.template.json` or `.env.example` changed (or if you installed with `--copy` / `-Copy`), re-run `./install.sh` or `.\install.ps1`.
