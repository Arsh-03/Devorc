#!/usr/bin/env bash
# ==============================================================================
# Global AI Agent Orchestration Kit - Installer (macOS / Linux / Git Bash)
# Installs GEMINI.md, workflows/, skills/, and renders mcp_config.json into
# ~/.gemini/antigravity/
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${HOME}/.gemini/antigravity"
CONFIG_DIR="${HOME}/.gemini/config"
MODE="symlink"

for arg in "$@"; do
  case "$arg" in
    --copy) MODE="copy" ;;
    --symlink) MODE="symlink" ;;
    -h|--help)
      echo "Usage: ./install.sh [--symlink | --copy]"
      echo "  --symlink  Symlink GEMINI.md, skills/, and workflows/ (default)"
      echo "  --copy     Copy files instead of symlinking"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

echo "==> Installing Devorc to: ${CONFIG_DIR} and ${TARGET_DIR}"

# 1. Verify prerequisites
missing=0
for cmd in git node npx; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    echo "ERROR: Required prerequisite '$cmd' is not installed or not in PATH." >&2
    missing=1
  fi
done
if [ "$missing" -ne 0 ]; then
  echo "Please install missing prerequisites and re-run ./install.sh." >&2
  exit 1
fi

mkdir -p "${TARGET_DIR}" "${CONFIG_DIR}"

# 2. Initialize .env from .env.example if missing
ENV_FILE="${SCRIPT_DIR}/.env"
if [ ! -f "${ENV_FILE}" ]; then
  cp "${SCRIPT_DIR}/.env.example" "${ENV_FILE}"
  echo "==> Created .env from .env.example."
  echo "    IMPORTANT: Edit ${ENV_FILE} with your real API keys and re-run ./install.sh to update mcp_config.json."
fi

# 3. Helper to link or copy items with backup
install_item() {
  local name="$1"
  local dest_base="${2:-${TARGET_DIR}}"
  local dest_name="${3:-${name}}"
  local src="${SCRIPT_DIR}/${name}"
  local dest="${dest_base}/${dest_name}"

  if [ ! -e "${src}" ]; then
    echo "WARNING: Source ${src} not found, skipping." >&2
    return
  fi

  if [ -L "${dest}" ]; then
    rm -f "${dest}"
  elif [ -e "${dest}" ]; then
    local backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
    echo "    Backing up existing ${dest} -> ${backup}"
    mv "${dest}" "${backup}"
  fi

  if [ "${MODE}" = "symlink" ]; then
    if ln -s "${src}" "${dest}" 2>/dev/null; then
      echo "    Linked ${name} -> ${dest}"
    else
      echo "    Symlink failed (permissions); copying ${name} -> ${dest}"
      cp -R "${src}" "${dest}"
    fi
  else
    cp -R "${src}" "${dest}"
    echo "    Copied ${name} -> ${dest}"
  fi
}

# Antigravity 2.0 global discovery (~/.gemini/config/)
install_item "GEMINI.md" "${CONFIG_DIR}" "GEMINI.md"
install_item "skills" "${CONFIG_DIR}" "skills"

# Legacy & MCP config directory (~/.gemini/antigravity/)
install_item "GEMINI.md" "${TARGET_DIR}" "GEMINI.md"
install_item "skills" "${TARGET_DIR}" "skills"
install_item "workflows" "${TARGET_DIR}" "global_workflows"

# 4. Render mcp_config.json from template + .env using Node.js for safe JSON escaping
TEMPLATE_FILE="${SCRIPT_DIR}/mcp_config.template.json"
MCP_OUT="${TARGET_DIR}/mcp_config.json"

node -e '
const fs = require("fs");
const envPath = process.argv[1];
const tplPath = process.argv[2];
const outPath = process.argv[3];

const envVars = {};
const envLines = fs.readFileSync(envPath, "utf8").split(/\r?\n/);
for (const rawLine of envLines) {
  const line = rawLine.trim();
  if (!line || line.startsWith("#")) continue;
  const idx = line.indexOf("=");
  if (idx === -1) continue;
  const key = line.slice(0, idx).trim();
  let val = line.slice(idx + 1).trim();
  if ((val.startsWith("\"") && val.endsWith("\"")) || (val.startsWith("\x27") && val.endsWith("\x27"))) {
    val = val.slice(1, -1);
  }
  envVars[key] = val;
}

const tpl = fs.readFileSync(tplPath, "utf8");
const rendered = tpl.replace(/\$\{([A-Za-z0-9_]+)\}/g, (match, name) => {
  const val = Object.prototype.hasOwnProperty.call(envVars, name) ? envVars[name] : (process.env[name] || "");
  return JSON.stringify(val).slice(1, -1);
});

JSON.parse(rendered);
fs.writeFileSync(outPath, rendered, "utf8");
' "${ENV_FILE}" "${TEMPLATE_FILE}" "${MCP_OUT}"

chmod 600 "${MCP_OUT}" 2>/dev/null || true
echo "==> Rendered ${MCP_OUT} from template + .env (secrets not tracked in Git)."
echo "==> Done! Restart your AI agent session to pick up updated configs."
