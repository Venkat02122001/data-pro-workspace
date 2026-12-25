---
description: "Read-only default and two-step confirmation for every non-read action on data platforms, cloud, APIs and git remotes."
applyTo: "**"
---

# Safety and approvals

Summarised in `AGENTS.md` section 2. This file adds the operational detail.

## Action classification

| Class | Examples | Rule |
|---|---|---|
| Read | `SELECT`, `SHOW`, `DESCRIBE`, `EXPLAIN`, `INFORMATION_SCHEMA`/`ACCOUNT_USAGE` queries, `GET` APIs, `git status/log/diff/fetch`, `dbt compile`, `dbt ls`, local tests | Allowed. Must be bounded (`LIMIT`, date or partition filter) |
| Local write | Editing files in this workspace, creating venvs, running local linters | Allowed |
| Remote write | DML (`INSERT/UPDATE/DELETE/MERGE/COPY INTO/TRUNCATE`), DDL (`CREATE/ALTER/DROP/REPLACE`), `CALL`, `GRANT/REVOKE`, task/pipe/job resume or suspend, `dbt run/build/seed/snapshot` against shared targets, API `POST/PUT/PATCH/DELETE`, `git push`, PR create/merge, sending messages | **Two-step confirmation** |
| Production | Anything targeting an environment with `access: production` in `config/environments.yaml` | **Never directly.** Only through reviewed CI/CD |

## Confirmation message format

```
Proposed action
- Target: <account / environment / database.schema.object / repo / endpoint>
- Exact command(s):
  <SQL or shell, verbatim>
- Expected effect: <rows/objects affected, cost, duration>
- Reversible? <yes/no + rollback command>
Do you want to execute this?
```

Execute only after a fresh explicit "yes". Re-ask if anything changes.

## Hidden write paths: treat as remote write

- `SELECT` that calls procedures or external functions, or `SYSTEM$` functions with side effects.
- `CREATE TEMPORARY`/`TRANSIENT` objects in shared schemas.
- Notebook cells, scripts or Makefile targets that wrap any of the above.
- MCP or tool calls that mutate state.

## Cost guardrails

- Before a heavy read (full scans of large tables), check the size first (`SHOW TABLES`, `INFORMATION_SCHEMA.TABLES`, or the query profile/`EXPLAIN`) and state the estimated cost.
- Use the smallest warehouse or cluster that works, and set statement timeouts where supported.
