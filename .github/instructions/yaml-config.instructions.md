---
description: "Rules for YAML/TOML/JSON config: dbt, orchestration, CI, data contracts."
applyTo: "**/*.{yml,yaml,toml,json}"
---

# YAML and config files

- Use 2-space indent and no tabs. Quote strings that could be misread (`"on"`, `"no"`, `"01"`, versions, times).
- Never put secrets in config. Use env var references (`{{ env_var('X') }}` in dbt, `${X}` elsewhere) or secret-manager lookups.
- Commit templates as `*.example`. Keep real files (`profiles.yml`, `connections.toml`, `mcp.json`) in `secrets/` or gitignored.
- One concern per file. Keep environment-specific values in clearly named overlays (`dev`, `test`, `prod`), not in duplicated files.
- Validate before commit: `check-yaml`/`check-json`/`check-toml` hooks, plus `dbt parse` for dbt projects.
- CI/CD workflow files:
  - Pin actions by version or SHA.
  - Use least-privilege `permissions:`.
  - Gate production jobs behind protected environments with required reviewers.
- Document every non-obvious key with a short comment.
