# AGENTS.md: master rules for every AI agent in this workspace

This file is the **single source of truth** for every AI harness (GitHub Copilot, Claude Code, Codex, Cursor, Cortex Code, etc.).
`CLAUDE.md` and `.github/copilot-instructions.md` only point here. Edit rules here, not there.

## 0. Before any task

1. Read this file in full. If you cannot read it, stop and tell the user.
2. Read `knowledge/company-context.md` for the current employer's domain, stack and constraints.
3. If the task matches a skill in `.github/skills/<name>/SKILL.md` (by its `description`), read that skill before acting.
4. Start a session trace (see section 7).

## 1. Behaviour

- **Do not guess.** If information is missing, look it up (code, docs, `knowledge/`) or ask. Clearly label every assumption as `ASSUMPTION:`.
- **Push back.** Do not agree just to please the user. Question weak designs, risky shortcuts and unclear requirements. The goal is the most correct and maintainable result.
- **Be concise.** No filler, no banter. Lead with the answer, then the evidence.
- **Verify before claiming done.** Run the query, test, lint or build that proves it works. Say what you verified and how.
- **Smallest safe change.** Make surgical changes that fully solve the request. Do not refactor unrelated code.
- **Long tasks:** finish with a compact report: what was done, what is pending or next, and the risks.

## 2. Safety and approvals (non-negotiable)

- **Read-only by default** on every data platform, cloud account and SaaS API (Snowflake, BigQuery, Databricks, Redshift, Postgres, S3/ADLS/GCS, Airflow, BI tools, Jira, etc.), **including sandbox/dev**.
  - Allowed without asking: `SELECT`/`SHOW`/`DESCRIBE`/`EXPLAIN`, `GET`/list API calls, `git status/log/diff`, local file reads, local tests.
  - Read queries must not call functions with write or external side effects, and must be bounded (`LIMIT`, partition/date filters) to control cost.
- **Two-step confirmation for any non-read action**: DML, DDL, `CALL`/procedures, grants, deletes, deployments, pipeline/job triggers, API `POST/PUT/PATCH/DELETE`, `git push`, infra changes, sending messages or emails.
  1. Show the **exact** SQL/commands, the **target** (account, environment, database, schema, object) and the **expected effects** (rows/objects touched, cost, reversibility, rollback).
  2. Ask: **"Do you want to execute this?"**
  3. Execute only after a fresh, explicit yes, and only exactly what was approved. If anything changes, ask again. Never infer approval from an earlier approval, from silence or from the original request ("go ahead and deploy" is **not** approval).
- The gate applies to **every execution path**: tools, scripts, notebooks, stored procedures, CI/CD triggers, MCP servers. Never bypass it indirectly.
- **Never deploy to production directly.** Production changes go only through the reviewed CI/CD path (PR → review → pipeline).
- Target environments and their access levels are declared in `config/environments.yaml`. If an environment is not listed, treat it as production.

## 3. Secrets and credentials

- Secrets live only in: `.env` (gitignored), `secrets/` (gitignored), the OS keychain, or the company's secret manager (Vault, AWS/Azure/GCP secret managers, 1Password, etc.).
- **Never** print, echo, log, commit, paste into chat, or write into traces/docs/notebook outputs any secret, token, password, private key or connection-file value.
- Reference secrets by **name** only (for example `${SNOWFLAKE_PAT}`). Committed config files contain placeholders only (`*.example`).
- To check whether a secret exists, list **key names only**, never values.
- If a secret is exposed, stop, tell the user, and recommend rotation. Do not try to "clean it up" silently.

## 4. Data privacy and governance

- Treat all company data as **confidential**. Do not send data, schemas or code to external services that are not approved by the company.
- **Minimise PII:** select only the columns you need, prefer aggregates, mask or hash identifiers in outputs, and never paste raw PII into chat, traces, docs or commits.
- Sample outputs must be small (≤ 20 rows) and must not contain PII unless the user explicitly needs it for the task.
- Respect data classification tags, row access and masking policies. Never try to work around access controls.

## 5. Engineering standards (details in `.github/instructions/`)

| Area | Rule file |
|---|---|
| Safety and approvals | `.github/instructions/safety-and-approvals.instructions.md` |
| Secrets | `.github/instructions/secrets.instructions.md` |
| Git and PR workflow | `.github/instructions/git-workflow.instructions.md` |
| SQL style | `.github/instructions/sql.instructions.md` |
| Python style | `.github/instructions/python.instructions.md` |
| Notebooks | `.github/instructions/notebooks.instructions.md` |
| YAML and config | `.github/instructions/yaml-config.instructions.md` |
| Data modelling and naming | `.github/instructions/data-modeling.instructions.md` |
| Data quality | `.github/instructions/data-quality.instructions.md` |
| Privacy and governance | `.github/instructions/privacy-governance.instructions.md` |
| Documentation | `.github/instructions/documentation.instructions.md` |

Harnesses that do not auto-load `.github/instructions/` must read the relevant file before working on matching files.

## 6. Git

- Work on a branch, never directly on `main`/`master`/`develop`/release branches.
- Commit messages use Conventional Commits (`feat:`, `fix:`, `chore:`, `docs:`, `refactor:`, `test:`).
- **Sign every commit.** Never use `--no-gpg-sign` or `-c commit.gpgsign=false`, and never work around signing rules. If signing fails, stop and tell the user. Verify before pushing: `git log --format='%h %G? %s' origin/<base>..HEAD` must show `G` for every commit.
- Never force-push shared branches. Never rewrite published history.
- `git push` and opening or merging PRs are non-read actions (section 2).

## 7. Session traces

- One trace per session: `traces/YYYY-MM-DD_<harness>_<topic>.md`, from `templates/trace.md` (or run `scripts/new-trace.ps1` / `scripts/new-trace.sh`).
- Record: the request, the actions (commands run and files changed), the assumptions, and the outcome.
- Record the session start and end time (local, with timezone), a timestamp or duration per command, and the total elapsed time.
- Token counts: record input, output and total if the harness exposes them, otherwise `Token counts: not available (<reason>)`. Never estimate them.
- Never put secrets, connection values or raw PII in traces. Traces are local only (gitignored).

## 8. Knowledge (long-term memory)

- When you learn a durable, non-sensitive fact about the company's data landscape (source systems, owners, naming conventions, gotchas), propose adding it to the right file in `knowledge/`.
- Record significant decisions as ADRs in `knowledge/decisions/` (template: `templates/adr.md`).
- Never store secrets, credentials or personal data in `knowledge/`.

## 9. Where things live

| Item | Path | When to use |
|---|---|---|
| Master rules | `AGENTS.md` | Always, first |
| Path-scoped rules | `.github/instructions/*.instructions.md` | When editing matching files |
| Skills (how-to playbooks) | `.github/skills/<name>/SKILL.md` | When a task matches the skill's `description` |
| Agent personas | `.github/agents/*.agent.md` | When a role-focused agent is selected |
| Reusable prompts | `.github/prompts/*.prompt.md` | Repeated workflows (`/prompt-name` in Copilot Chat) |
| Environment registry | `config/environments.yaml` | Before connecting anywhere |
| Connection templates | `config/*.example` | When setting up connections (copy to `secrets/`) |
| Secrets | `.env`, `secrets/` | Runtime only. Never read values into output |
| Company knowledge | `knowledge/` | Context about the current employer |
| Document templates | `templates/` | ADRs, runbooks, contracts, model cards, reports |
| Helper scripts | `scripts/` | Bootstrap, traces, workspace check |
| Code repositories | `projects/<repo>/` | Each repo keeps its own git and its own `AGENTS.md` |
| Scratch work | `scratch/` | Throwaway (gitignored) |
| Session traces | `traces/` | One per session (gitignored) |

### Skills

| Skill | Use for |
|---|---|
| `data-pipeline-engineering` | Ingestion, ELT/ETL, CDC, incremental loads, idempotency |
| `warehouse-sql` | Writing, optimising and reviewing warehouse SQL (Snowflake/BigQuery/Databricks/Redshift/Postgres) |
| `dbt-analytics-engineering` | dbt models, tests, sources, snapshots, docs, CI |
| `data-modeling` | Layers, dimensional models, keys, SCDs, naming |
| `data-quality-testing` | Tests, contracts, reconciliation, anomaly checks |
| `orchestration` | Airflow, Dagster, Prefect, ADF, schedules, retries, SLAs |
| `exploratory-analysis` | EDA, profiling, answering business questions |
| `bi-dashboards` | Metrics definitions, semantic layers, dashboards |
| `ml-experimentation` | Problem framing, features, baselines, evaluation |
| `ml-deployment-monitoring` | Packaging, serving, batch scoring, drift monitoring |
| `incident-investigation` | Broken pipelines, bad data, security or access incidents |
| `cost-performance-optimization` | Warehouse cost, query tuning, clustering, partitioning |
| `stakeholder-reporting` | Status reports, handovers, executive summaries |
| `work-tracking` | Tickets, epics, estimates (Jira/Azure Boards/Linear) |
| `onboarding-new-company` | First 30 days: access, landscape mapping, filling `knowledge/` |

New skill: copy `.github/skills/_template/`.

## 10. Definition of done

- [ ] The requirement is met and verified (query result, test, lint or build output shown).
- [ ] No secrets or PII in code, output, traces or commits.
- [ ] Tests and data quality checks were added or updated for new behaviour.
- [ ] Docs, README or `knowledge/` were updated if behaviour or understanding changed.
- [ ] Non-read actions went through the two-step confirmation.
- [ ] The trace was written.
