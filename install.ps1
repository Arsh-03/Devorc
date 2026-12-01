<#
.SYNOPSIS
    Global AI Agent Orchestration Kit - Windows PowerShell Installer
.DESCRIPTION
    Links or copies GEMINI.md, workflows/, and skills/ into $env:USERPROFILE\.gemini\antigravity\,
    initializes .env from .env.example, and safely injects secrets into mcp_config.json.
.PARAMETER Copy
    Copy files instead of creating symlinks/junctions.
#>
[CmdletBinding()]
param(
    [switch]$Copy
)

$ErrorActionPreference = "Stop"

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TargetDir = Join-Path $env:USERPROFILE ".gemini\antigravity"
$ConfigDir = Join-Path $env:USERPROFILE ".gemini\config"

Write-Host "==> Installing Devorc to: $ConfigDir and $TargetDir" -ForegroundColor Cyan

# 1. Verify prerequisites
$missing = @()
foreach ($cmd in @("git", "node", "npx")) {
    if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
        $missing += $cmd
    }
}
if ($missing.Count -gt 0) {
    Write-Error "Missing required prerequisites in PATH: $($missing -join ', '). Please install them and re-run."
    exit 1
}

if (-not (Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}
if (-not (Test-Path $ConfigDir)) {
    New-Item -ItemType Directory -Path $ConfigDir -Force | Out-Null
}

# 2. Initialize .env from .env.example if missing
$EnvFile = Join-Path $ScriptDir ".env"
$EnvExample = Join-Path $ScriptDir ".env.example"
if (-not (Test-Path $EnvFile)) {
    Copy-Item -Path $EnvExample -Destination $EnvFile
    Write-Host "==> Created .env from .env.example." -ForegroundColor Yellow
    Write-Host "    IMPORTANT: Edit $EnvFile with your real API keys and re-run .\install.ps1 to update mcp_config.json." -ForegroundColor Yellow
}

# 3. Helper to link or copy items with backup
function Install-KitItem {
    param(
        [string]$Name,
        [string]$DestBase = $TargetDir,
        [string]$DestName = $Name,
        [bool]$IsDirectory
    )

    $Src = Join-Path $ScriptDir $Name
    $Dest = Join-Path $DestBase $DestName

    if (-not (Test-Path $Src)) {
        Write-Warning "Source $Src not found, skipping."
        return
    }

    if (Test-Path $Dest) {
        $item = Get-Item $Dest -Force
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
            $item.Delete()
        } else {
            $timestamp = Get-Date -Format "yyyyMMddHHmmss"
            $backup = "$Dest.bak.$timestamp"
            Write-Host "    Backing up existing $Dest -> $backup"
            Move-Item -Path $Dest -Destination $backup -Force
        }
    }

    if (-not $Copy) {
        try {
            if ($IsDirectory) {
                New-Item -ItemType Junction -Path $Dest -Target $Src -ErrorAction Stop | Out-Null
            } else {
                New-Item -ItemType SymbolicLink -Path $Dest -Target $Src -ErrorAction Stop | Out-Null
            }
            Write-Host "    Linked $Name -> $Dest" -ForegroundColor Green
            return
        } catch {
            Write-Host "    Link failed (Developer Mode/Admin not enabled); falling back to copy for $Name." -ForegroundColor DarkYellow
        }
    }

    if ($IsDirectory) {
        Copy-Item -Path $Src -Destination $Dest -Recurse -Force
    } else {
        Copy-Item -Path $Src -Destination $Dest -Force
    }
    Write-Host "    Copied $Name -> $Dest" -ForegroundColor Green
}

# Antigravity 2.0 global discovery (~/.gemini/config/)
Install-KitItem -Name "GEMINI.md" -DestBase $ConfigDir -IsDirectory $false
Install-KitItem -Name "skills" -DestBase $ConfigDir -IsDirectory $true

# Legacy & MCP config directory (~/.gemini/antigravity/)
Install-KitItem -Name "GEMINI.md" -DestBase $TargetDir -IsDirectory $false
Install-KitItem -Name "skills" -DestBase $TargetDir -IsDirectory $true
Install-KitItem -Name "workflows" -DestBase $TargetDir -DestName "global_workflows" -IsDirectory $true

# 4. Render mcp_config.json from template + .env
$TemplateFile = Join-Path $ScriptDir "mcp_config.template.json"
$McpOut = Join-Path $TargetDir "mcp_config.json"

$envMap = @{}
foreach ($rawLine in Get-Content -Path $EnvFile) {
    $line = $rawLine.Trim()
    if ([string]::IsNullOrWhiteSpace($line) -or $line.StartsWith("#")) { continue }
    $idx = $line.IndexOf("=")
    if ($idx -lt 1) { continue }
    $key = $line.Substring(0, $idx).Trim()
    $val = $line.Substring($idx + 1).Trim()
    if (($val.StartsWith('"') -and $val.EndsWith('"')) -or ($val.StartsWith("'") -and $val.EndsWith("'"))) {
        $val = $val.Substring(1, $val.Length - 2)
    }
    $envMap[$key] = $val
}

$templateContent = Get-Content -Path $TemplateFile -Raw -Encoding UTF8
$rendered = [regex]::Replace($templateContent, '\$\{([A-Za-z0-9_]+)\}', {
    param($m)
    $varName = $m.Groups[1].Value
    $val = if ($envMap.ContainsKey($varName)) { $envMap[$varName] } else { [Environment]::GetEnvironmentVariable($varName) }
    if ($null -eq $val) { $val = "" }
    # Escape backslashes and quotes for valid JSON string literal
    $escaped = ($val | ConvertTo-Json -Compress)
    return $escaped.Substring(1, $escaped.Length - 2)
})

# Validate JSON before writing
$null = $rendered | ConvertFrom-Json
[System.IO.File]::WriteAllText($McpOut, $rendered, [System.Text.UTF8Encoding]::new($false))

Write-Host "==> Rendered $McpOut from template + .env (secrets not tracked in Git)." -ForegroundColor Cyan
Write-Host "==> Done! Restart your AI agent session to pick up updated configs." -ForegroundColor Green
