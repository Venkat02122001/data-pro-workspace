#!/usr/bin/env bash
# Bootstrap the data workspace: .env, Python venv + tooling, git, pre-commit, validation.
# Safe to re-run. Never overwrites an existing .env or secrets.
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
echo "==> Workspace: $ROOT"

if [ ! -f .env ]; then
  cp .env.example .env
  echo "==> Created .env from .env.example (fill in values locally; never commit)."
else
  echo "==> .env exists; leaving it untouched."
fi

PY="$(command -v python3 || command -v python || true)"
[ -z "$PY" ] && { echo "Python 3.11+ not found on PATH." >&2; exit 1; }

[ -d .venv ] || { echo "==> Creating .venv"; "$PY" -m venv .venv; }
VPY="$ROOT/.venv/bin/python"
"$VPY" -m pip install --quiet --upgrade pip
"$VPY" -m pip install --quiet pre-commit ruff sqlfluff pyyaml

if [ ! -d .git ]; then
  echo "==> git init"
  git init --quiet -b main
fi

echo "==> Installing pre-commit hooks"
"$VPY" -m pre_commit install

echo "==> Validating workspace"
"$VPY" scripts/check-workspace.py

cat <<'EOF'

Next steps:
  1. Fill knowledge/company-context.md (or run /first-week-onboarding in Copilot Chat)
  2. Edit config/environments.yaml
  3. Copy config/*.example -> secrets/ (drop .example) and fill locally
  4. Set up commit signing (see .github/instructions/git-workflow.instructions.md)
  5. Clone repos into projects/
EOF
