---
description: "How secrets and credentials are stored, referenced and protected."
applyTo: "**"
---

# Secrets

- Storage, in order of preference: company secret manager → OS keychain → `secrets/` or `.env` (gitignored).
- Committed files contain placeholders only. Templates end in `.example` (`config/connections.toml.example`, `.env.example`).
- Code reads secrets from environment variables or secret-manager SDKs, never from hard-coded literals.
- Prefer short-lived credentials: SSO/OAuth, key-pair auth, PATs with expiry, workload identity, and IAM roles over static keys.
- Use least privilege: separate read-only roles for agents and analysis, and write roles only in CI.

## Agent rules

- Never `cat`/`type`/`Get-Content`/print `.env`, `secrets/*`, `connections.toml`, `profiles.yml`, keys or tokens.
- To verify configuration, list key **names** only:
  - PowerShell: `Get-Content .env | ForEach-Object { ($_ -split '=')[0] }`
  - bash: `cut -d= -f1 .env`
- Never pass secrets as command-line arguments (they leak to shell history and process lists). Use env vars or files.
- Mask secrets in logs, errors, notebook outputs and screenshots.
- If a secret appears in output, a commit or a trace: stop, tell the user, and recommend immediate rotation and history cleanup.

## Pre-commit protection

`gitleaks` and `detect-private-key` run on every commit (`.pre-commit-config.yaml`). Never bypass them with `--no-verify`.
