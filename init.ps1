# ai-dev-framework initialization script (Windows PowerShell)
# This script scaffolds the .ai/ directory structure in any project
#
# Usage:
#   .\init.ps1                    # Scaffolds .ai/ in current directory
#   .\init.ps1 C:\path\to\project # Scaffolds .ai/ in specified directory
#
# On Linux/macOS use init.sh instead

param(
    [string]$TargetDir = "."
)

# Resolve paths
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$TemplatesDir = Join-Path $ScriptDir "templates"
$TargetDir = Resolve-Path $TargetDir
$AiDir = Join-Path $TargetDir ".ai"

# Color output helpers
function Write-Success { param($msg) Write-Host "✓ $msg" -ForegroundColor Green }
function Write-Fail    { param($msg) Write-Host "✗ $msg" -ForegroundColor Red }
function Write-Info    { param($msg) Write-Host "ℹ $msg" -ForegroundColor Yellow }

# ── Guard: already exists? ───────────────────────────────────────────────────
if (Test-Path $AiDir) {
    Write-Fail ".ai/ directory already exists in $TargetDir"
    Write-Host ""
    $reply = Read-Host "Do you want to overwrite it? (yes/no)"
    if ($reply -notmatch "^[Yy][Ee][Ss]$") {
        Write-Info "Aborted. No changes made."
        exit 0
    }
    Write-Info "Removing existing .ai/ directory..."
    Remove-Item -Recurse -Force $AiDir
}

# ── Create directory structure ────────────────────────────────────────────────
Write-Info "Creating .ai/ directory structure..."

New-Item -ItemType Directory -Force -Path $AiDir          | Out-Null
New-Item -ItemType Directory -Force -Path "$AiDir\decisions"  | Out-Null
New-Item -ItemType Directory -Force -Path "$AiDir\components" | Out-Null
New-Item -ItemType Directory -Force -Path "$AiDir\archives"   | Out-Null

Write-Success "Directory structure created"

# ── Copy core memory files ────────────────────────────────────────────────────
Write-Info "Copying template files..."

$coreFiles = @(
    "PROJECT.md", "SESSION.md", "COORDINATOR.md",
    "SESSION-LOG.md", "WORKSPACE.md",
    "engineering-memory.md", "rework-prevention.md"
)
foreach ($f in $coreFiles) {
    Copy-Item "$TemplatesDir\$f" "$AiDir\$f"
}
Write-Success "Core files copied"

# ── Copy decision files ───────────────────────────────────────────────────────
$decisionFiles = @(
    "architecture.md", "design-patterns.md", "security.md",
    "performance.md", "third-party.md", "rejected-ideas.md"
)
foreach ($f in $decisionFiles) {
    Copy-Item "$TemplatesDir\decisions\$f" "$AiDir\decisions\$f"
}
Write-Success "Decision files copied"

# ── Copy component template ───────────────────────────────────────────────────
Copy-Item "$TemplatesDir\components\_TEMPLATE.md" "$AiDir\components\_TEMPLATE.md"
Write-Success "Component template copied"

# ── Initialise PROJECT.md ─────────────────────────────────────────────────────
Write-Info "Initializing PROJECT.md..."

$timestamp = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
$projectFile = "$AiDir\PROJECT.md"

(Get-Content $projectFile) `
    -replace "bootstrap_status: COMPLETE",        "bootstrap_status: IN_PROGRESS" `
    -replace "\[Last Updated\]: \[YYYY-MM-DD HH:MM\]", "[Last Updated]: $timestamp" |
    Set-Content $projectFile

Write-Success "PROJECT.md initialized (bootstrap_status: IN_PROGRESS)"

# ── Write initial SESSION-LOG.md ──────────────────────────────────────────────
Write-Info "Creating initial session log entry..."

$sessionLog = @"
# Session Log

**Purpose**: Chronological record of all development sessions.

---

## Session: $timestamp
**Agent**: init.ps1 script
**Objective**: Initialize ai-dev-framework
**Outcome**: ``PARTIAL``

### Summary
Created .ai/ directory structure with all template files. Bootstrap status set to
IN_PROGRESS. An AI agent should complete the bootstrap process by scanning the
project and filling in PROJECT.md details.

### Changes Made
- Created .ai/ directory structure
- Copied all template files
- Initialized PROJECT.md with placeholder values

### Next Session Should
**Start with**: AI agent should run bootstrap protocol (see bootstrap/BOOTSTRAP.md).

**Priority**: HIGH — Framework is not usable until bootstrap completes.

---
"@

Set-Content -Path "$AiDir\SESSION-LOG.md" -Value $sessionLog
Write-Success "Initial session log entry created"

# ── Summary ───────────────────────────────────────────────────────────────────
Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Success "ai-dev-framework initialized successfully!"
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Created in: $AiDir"
Write-Host ""
Write-Host "Files created:"
Write-Host "  - PROJECT.md (needs completion via bootstrap)"
Write-Host "  - SESSION.md"
Write-Host "  - COORDINATOR.md"
Write-Host "  - SESSION-LOG.md"
Write-Host "  - WORKSPACE.md"
Write-Host "  - engineering-memory.md"
Write-Host "  - rework-prevention.md"
Write-Host "  - decisions/  (6 files)"
Write-Host "  - components/ (_TEMPLATE.md)"
Write-Host ""
Write-Info "Next steps:"
Write-Host "  1. Have an AI agent read .ai/PROJECT.md"
Write-Host "  2. Agent follows bootstrap protocol in bootstrap/BOOTSTRAP.md"
Write-Host "  3. Agent scans project and completes PROJECT.md"
Write-Host "  4. Once bootstrap_status: COMPLETE, framework is ready"
Write-Host ""
Write-Info "For AI agents: read AGENTS.md in the framework directory for load sequence"
Write-Host ""
