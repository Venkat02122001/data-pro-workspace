#Requires -Version 5.1
<#
.SYNOPSIS
  Bootstrap the data workspace: .env, Python venv + tooling, git, pre-commit, validation.
  Safe to re-run. Never overwrites an existing .env or secrets.
#>
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

Write-Host "==> Workspace: $root"

if (-not (Test-Path '.env')) {
    Copy-Item '.env.example' '.env'
    Write-Host "==> Created .env from .env.example (fill in values locally; never commit)."
} else {
    Write-Host "==> .env exists; leaving it untouched."
}

$python = Get-Command python -ErrorAction SilentlyContinue
if (-not $python) { $python = Get-Command py -ErrorAction SilentlyContinue }
if (-not $python) { throw "Python 3.11+ not found on PATH. Install it and re-run." }

if (-not (Test-Path '.venv')) {
    Write-Host "==> Creating .venv"
    & $python.Source -m venv .venv
}
$venvPy = Join-Path $root '.venv\Scripts\python.exe'
& $venvPy -m pip install --quiet --upgrade pip
& $venvPy -m pip install --quiet pre-commit ruff sqlfluff pyyaml

if (-not (Test-Path '.git')) {
    Write-Host "==> git init"
    git init --quiet -b main
}

Write-Host "==> Installing pre-commit hooks"
& $venvPy -m pre_commit install

Write-Host "==> Validating workspace"
& $venvPy (Join-Path $root 'scripts\check-workspace.py')

Write-Host ""
Write-Host "Next steps:"
Write-Host "  1. Fill knowledge/company-context.md (or run /first-week-onboarding in Copilot Chat)"
Write-Host "  2. Edit config/environments.yaml"
Write-Host "  3. Copy config/*.example -> secrets/ (drop .example) and fill locally"
Write-Host "  4. Set up commit signing (see .github/instructions/git-workflow.instructions.md)"
Write-Host "  5. Clone repos into projects/"
