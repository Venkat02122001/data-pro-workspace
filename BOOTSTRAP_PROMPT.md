# BOOTSTRAP PROMPT: rebuild the Data Professional Workspace from scratch

> Copy **everything below the line** into an AI coding agent (GitHub Copilot agent mode, Claude Code, Codex, Cursor...) opened on an **empty folder**.
> It contains no company data and no secrets. It is a generic, portable spec.

---

You are building my personal, company-agnostic **Data Professional Workspace**: a folder I open in VS Code at any employer to do end-to-end data work (data engineering, analytics engineering, analysis, data science, ML engineering) with AI agents. It contains rules, skills, agent personas, reusable prompts, templates, config templates and helper scripts. It contains **no data and no secrets**.

## How to work
- Create every file listed below with real, useful, production-quality content (not placeholders like "TODO: write rules"). Placeholders are allowed only where company-specific values belong (`<DB>`, `<ROLE>`, empty table rows in knowledge files).
- Your tools may not create parent folders automatically. Create the folders first.
- Write concise, imperative, checklist-style Markdown. Use tables where useful. Keep everything generic: no personal paths, names, accounts or employer names.
- Where this spec says **VERBATIM**, copy the text exactly.
- When finished, run the validation in the "Verify" section, fix any problems, and report: the tree, the file count, and the validation output.

## Target tree
```
data-pro-workspace/
├── AGENTS.md                         # VERBATIM below: master rules (single source of truth)
├── CLAUDE.md                         # pointer → AGENTS.md
├── README.md
├── BOOTSTRAP_PROMPT.md               # save THIS prompt here verbatim
├── .gitignore  .gitattributes  .editorconfig  .env.example
├── .pre-commit-config.yaml  .sqlfluff  pyproject.toml
├── .github/
│   ├── copilot-instructions.md       # pointer → AGENTS.md
│   ├── pull_request_template.md
│   ├── instructions/                 # 11 *.instructions.md (frontmatter: description, applyTo)
│   ├── skills/                       # 15 skills + _template, each <name>/SKILL.md (frontmatter: name, description, argument-hint)
│   ├── agents/                       # 7 *.agent.md (frontmatter: description)
│   └── prompts/                      # 10 *.prompt.md (frontmatter: description; use ${input:name:hint} variables)
├── .vscode/ settings.json  extensions.json  mcp.example.json
├── config/ environments.yaml  connections.toml.example  profiles.yml.example
├── secrets/ README.md  .gitkeep      # contents gitignored
├── knowledge/ company-context.md  data-landscape.md  glossary.md  teams-and-owners.md  lessons-learned.md  decisions/README.md
├── templates/ trace.md adr.md data-contract.yaml source-onboarding.md runbook.md incident-report.md analysis-brief.md model-card.md experiment-log.md dashboard-spec.md handover.md status-report.md
├── scripts/ bootstrap.ps1  bootstrap.sh  new-trace.ps1  new-trace.sh  check-workspace.py
├── projects/ README.md               # cloned repos go here (ignored)
├── scratch/ .gitkeep                 # throwaway (ignored)
└── traces/ README.md  .gitkeep       # session traces (ignored)
```

## 1. `AGENTS.md`: VERBATIM

````markdown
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
````

## 2. Pointers and root files
- `CLAUDE.md` and `.github/copilot-instructions.md`: one line: "Before doing anything else, read and follow `AGENTS.md` (workspace root). Its rules are mandatory. If you cannot find it, stop and tell the user."
- `README.md`:
  - purpose (portable, company-agnostic, no data or secrets)
  - quick start (`./scripts/bootstrap.ps1` or `./scripts/bootstrap.sh`, and what the script does)
  - post-bootstrap steps (fill `knowledge/`, edit `config/environments.yaml`, copy `config/*.example` → `secrets/`, clone into `projects/`)
  - a folder map with comments
  - a table explaining the AI layers (AGENTS.md = always; instructions = auto by applyTo; skills = on demand; agents = picker; prompts = `/name`; knowledge = company memory)
  - a day-to-day prompt cheat sheet
  - maintenance (`pre-commit autoupdate`, `python scripts/check-workspace.py`, how to add a skill)
- `.gitignore`. It must ignore:
  - `.env` and `.env.*` (but keep `!.env.example`)
  - `secrets/*` (except `README.md` and `.gitkeep`)
  - key and cert files: `*.pem *.p8 *.key *.pfx *.p12 *.jks`
  - config files with credentials: `connections.toml config.toml profiles.yml credentials*.json service-account*.json *token*.json .vscode/mcp.json`
  - `traces/*`, `scratch/*`, `projects/*` (keep their README/.gitkeep)
  - all data files: `*.csv *.tsv *.parquet *.avro *.orc *.xlsx *.xls *.feather *.pkl *.joblib *.h5 *.db *.sqlite *.duckdb`
  - Python caches and venvs
  - dbt `target/ dbt_packages/ logs/`
  - ML `mlruns/ wandb/`
  - OS and editor files
- `.gitattributes`: `* text=auto eol=lf`; `*.ps1/*.bat/*.cmd` use crlf; images and PDFs are binary.
- `.editorconfig`: utf-8, lf, final newline, trim whitespace (not for md), 4 spaces (2 for yml/yaml/json/toml/md/sql), crlf for ps1.
- `.env.example`: empty keys grouped by: warehouse (SNOWFLAKE_ACCOUNT/USER/PAT/ROLE/WAREHOUSE, DATABRICKS_HOST/TOKEN, GOOGLE_APPLICATION_CREDENTIALS, BIGQUERY_PROJECT, POSTGRES_URL), cloud (AWS_PROFILE, AZURE_SUBSCRIPTION_ID), dev tooling (GITHUB_TOKEN, JIRA_BASE_URL/EMAIL/API_TOKEN), BI/orchestration (BI_API_BASE_URL, BI_CLIENT_ID/SECRET, AIRFLOW_BASE_URL), and MLFLOW_TRACKING_URI. Add a header comment: agents reference keys by name only.
- `.pre-commit-config.yaml` hooks:
  - pre-commit-hooks v5.0.0 (check-yaml with `--allow-multiple-documents`, check-json, check-toml, end-of-file-fixer, trailing-whitespace, check-added-large-files 1024kb, detect-private-key, check-merge-conflict). **Not** no-commit-to-branch here (this personal repo commits to main), but add a comment saying project repos should add it.
  - gitleaks
  - ruff + ruff-format
  - sqlfluff-lint on `.sql`
  - nbstripout
  Pin recent tags and note `pre-commit autoupdate`.
- `.sqlfluff`: dialect snowflake (comment listing the alternatives), templater jinja, max line 120, upper keywords and functions, lower identifiers, explicit aliasing, trailing commas.
- `pyproject.toml`: ruff only (line 110, py311, exclude projects/scratch/.venv, rules E F W I B UP N S PD NPY SIM RUF, ignore S101) plus pytest config.

## 3. `.github/instructions/` (each has frontmatter `description` + `applyTo`)
1. `safety-and-approvals` (`**`):
   - an action classification table: Read / Local write / Remote write / Production, with examples and the rule for each
   - an exact confirmation message format (Target, Exact commands, Expected effect, Reversible + rollback, "Do you want to execute this?")
   - hidden write paths (procedures inside SELECT, temp objects in shared schemas, notebooks or scripts wrapping writes, mutating MCP calls)
   - cost guardrails (check size before heavy reads, smallest warehouse, timeouts)
2. `secrets` (`**`):
   - storage preference order
   - `*.example` templates
   - short-lived credentials and least privilege
   - never cat/print secret files
   - list key names only (PowerShell and bash one-liners)
   - never pass secrets as CLI args
   - leak response
   - never bypass gitleaks with `--no-verify`
3. `git-workflow` (`**`):
   - read repo README/CONTRIBUTING/AGENTS first
   - branch naming `<type>/<ticket>-<desc>`
   - Conventional Commits
   - mandatory signing plus a verification command
   - PR contents and evidence
   - push/PR/merge are remote writes
   - the "never" list
4. `sql` (`**/*.sql`):
   - style: uppercase keywords, snake_case, CTEs named for content, explicit joins, no `SELECT *` in prod, grain comment
   - correctness: fan-out checks, NULL semantics (`NOT IN` trap), UTC with `_at`/`_date`, decimals for money, deterministic `QUALIFY ROW_NUMBER()` dedupe, idempotent incrementals with lookback
   - performance: pruning, no DISTINCT to hide bugs, windows over self-joins
   - ad-hoc: always LIMIT, fully qualified names
5. `python` (`**/*.py`):
   - py3.11+, venv and lock file, ruff, type hints, src layout, pydantic-settings config
   - logging (no print, no secrets or PII), idempotency, specific exceptions
   - push compute to the warehouse; polars/duckdb locally; schema validation at boundaries
   - pytest with synthetic fixtures
   - ML seeds, tracking and shared feature code
6. `notebooks` (`**/*.ipynb`): exploration only, purpose cell, top-to-bottom runnable, env credentials, nbstripout, sampling stated, labelled charts, seeds.
7. `yaml-config` (`**/*.{yml,yaml,toml,json}`):
   - 2-space indent; quote ambiguous scalars
   - env var references, never secrets; `*.example` templates
   - env overlays, validation hooks and `dbt parse`
   - CI: pinned actions, least-privilege permissions, protected prod environments
8. `data-modeling` (`**/*.{sql,yml,yaml,py}`):
   - company conventions in `knowledge/data-landscape.md` override these defaults
   - layer table: raw / `stg_<source>__<entity>` / `int_` / `fct_`+`dim_` / `rpt_`, with purposes and rules
   - naming: `_id` vs `_sk`, `is_`/`has_`, `_at`/`_date`, `_amount` + currency
   - design: grain plus PK test, SCD2 columns, unknown member `-1`, soft deletes, justified incrementals, owners and docs
9. `data-quality` (`**/*.{sql,yml,yaml,py}`):
   - minimum test table (PK unique/not_null, relationships, accepted_values, freshness, volume, business rules)
   - tool preference order
   - required PR validation evidence (counts, PK, reconciliation, null rates, downstream impact)
   - severities error/warn with owners and runbooks
   - data contracts
10. `privacy-governance` (`**`): classification, PII examples, minimisation, no prod PII in dev or AI chats, masking and RLS respect, retention and deletion, ownership and catalog, security incidents as P1.
11. `documentation` (`**/*.md`):
    - write for the next engineer
    - generic and portable (no personal paths, accounts or laptop setup)
    - all pages for one project under one parent
    - README sections
    - templates
    - tables over prose
    - date-stamp; mark assumptions
    - update docs in the same PR

## 4. `.github/skills/` (folder name = `name` in frontmatter; description starts with what it does, then "Use when: ..." triggers)
Each SKILL.md has: inputs, a numbered workflow (read-only discovery → plan shown to the user → implement → verify with evidence → document), a checklist and pitfalls. Write the following skills:
- `_template`: a skeleton with the sections above.
- `data-pipeline-engineering`:
  - inputs (source, target, ownership)
  - 8-step workflow (discover, design via checklist, show plan or ADR, implement raw→staging→marts, test, validate, deploy via PR/CI only, operate with a runbook and update knowledge)
  - backfill rules
  - pitfalls (unreliable watermarks, time zones, hard deletes, MERGE with dup keys, schema drift, duplicate appends on retry)
  - also create `references/pipeline-checklist.md` (Source / Load / Target / Orchestration / Quality / Operations checkbox lists).
- `warehouse-sql`:
  - workflow (context from environments.yaml, metadata first, grain, write, correctness checks, EXPLAIN, present ≤ 20 rows without PII)
  - read-only reminder
  - dialect notes for Snowflake, BigQuery, Databricks and Postgres
  - also create `references/query-patterns.sql` with 7 read-only patterns, using plain placeholder identifiers (`db_name.schema_name.table_name`, `key_col`, ...; not `<angle>` tokens, so sqlfluff can parse them) and table aliases everywhere:
    1. key uniqueness
    2. show duplicates
    3. column profile
    4. 30-day daily volume
    5. join fan-out check
    6. latest-per-key QUALIFY
    7. old-vs-new reconciliation with FULL OUTER JOIN and IS DISTINCT FROM
- `dbt-analytics-engineering`: sources with freshness, staging conventions, ref only, grain and materialisation, YAML docs, tests and contracts, incremental config, safe local commands (parse/compile/ls; build only on a personal dev target), evidence via audit_helper, slim CI `state:modified+ --defer`, the list of remote-write dbt commands, and pitfalls.
- `data-modeling`:
  - Kimball workflow: process, grain, dimensions, facts (additive types), keys, history (SCD1/2, periodic and accumulating snapshots), edge cases, document with a Mermaid ERD
  - pattern-choice table: star / data vault / feature tables / OBT
  - checklist
- `data-quality-testing`: critical data elements, minimum tests, business rules, freshness and volume monitoring, migration reconciliation, contracts in CI, report format, and failing-test triage (never loosen tests without the owner).
- `orchestration`:
  - design rules: idempotent, interval-parameterised, compute in the warehouse, explicit deps, retries with backoff, timeouts, secrets backend, `max_active_runs`
  - read-only debugging workflow: first error, classify the failure, query history, fix plus rerun plan with confirmation, runbook
  - new-job checklist
- `exploratory-analysis`: frame with the analysis brief, trusted data first, profile, analyse (mix vs rate), stats hygiene, sanity-check totals, communicate the answer first, tools, and pitfalls (Simpson's paradox, survivorship, partial periods, time zones).
- `bi-dashboards`: spec first, metric logic in the mart or semantic layer, layout order, validation and RLS tests, performance, publish process, BI API rules (GET = read; others need confirmation), and why numbers mismatch.
- `ml-experimentation`: framing (is ML needed?), point-in-time data, time/group splits, baseline first, gradient boosting with MLflow tracking, evaluation (right metric, slices, calibration), SHAP sanity, model card, a leakage checklist, and reproducibility.
- `ml-deployment-monitoring`: serving-pattern table (batch / real-time / feature store), packaging and registry, shared feature code, CI/CD with a champion gate, shadow or canary, monitoring (PSI/KS drift, performance, latency, cost), retraining, and the LLM/GenAI section (approved endpoints only, RAG access control, eval set first, guardrails, no PII in logs).
- `incident-investigation`:
  - principles: read-only, preserve evidence, communicate early, mitigation vs fix
  - 7-step workflow: triage, timeline, hypotheses cheapest-first, scope, mitigate with confirmation, fix and verify, blameless report
  - security-incident section: P1; check logins, query history, grants, network policy and egress; rotation via the user; escalate
- `cost-performance-optimization`: measure first using usage views per platform, find the biggest lever, profile diagnosis, a fix list ordered by effort, estimate savings and confirm config changes, guardrails (resource monitors, budgets, timeouts), and pitfalls.
- `stakeholder-reporting`: bottom line first with RAG status, write for the audience, template map, workflow, sending is a remote write, and handover essentials (generic, one parent page).
- `work-tracking`: ticket anatomy (title, description, testable acceptance criteria, data extras), initiative breakdown, API rules (credentials from .env by name; search = read; create/update/transition/comment need confirmation), and example JQL.
- `onboarding-new-company`: week-1 access checklist (including approved AI tools policy and signing setup), weeks 1–3 read-only landscape mapping into `knowledge/`, weeks 3–6 quick wins and ADRs, and the expected output (filled knowledge files, environments.yaml, 30/60/90 plan).

## 5. `.github/agents/*.agent.md` (frontmatter `description`; body: persona, "Follow AGENTS.md", primary skills, a 5-step "How you work")
- `data-engineer`
- `analytics-engineer`
- `data-analyst` (read-only)
- `data-scientist`
- `ml-engineer`
- `planner` (READ-ONLY; outputs: goal and scope with ASSUMPTIONs, current state, 1–3 options with trade-offs, plan with skills and environments, risks, acceptance criteria, open questions)
- `reviewer` (READ-ONLY):
  - priority order: correctness, security and privacy, data quality, cost, maintainability
  - output table: Severity | File:line | Issue | Why | Fix
  - only high-confidence issues
  - a verdict

## 6. `.github/prompts/*.prompt.md` (frontmatter `description`; use `${input:name:hint}`)
- `start-session`: read rules and context, create a trace, summarise the relevant rules, skills and environments.
- `new-pipeline`: discovery, checklist, design approval, build, validate, PR and runbook.
- `new-dbt-model`: grain and PK, SQL and YAML, parse/compile, ask before build on shared targets, validate, PR with impact.
- `explore-dataset`: metadata, grain, profile, relationships, summary, knowledge additions.
- `debug-pipeline-failure`: read-only triage, timeline, hypotheses, root cause, fix and rerun with confirmation, incident draft.
- `review-sql`: act as the reviewer agent.
- `train-baseline-model`: framing, PIT dataset, baselines, evaluation, model card and experiment log.
- `write-handover`: generic, one parent, flag gaps.
- `weekly-status`: gather read-only, group by outcome, ≤ 1 page, don't send.
- `first-week-onboarding`: checklist, interview to fill knowledge and environments, read-only inventory, propose overrides (never weaken safety), 30/60/90 plan.

Also create `.github/pull_request_template.md` with these sections: What / Why / How / Validation evidence checklist / Data and ops impact / Rollback / Checklist (no secrets, data or PII; docs updated; commits signed).

## 7. `.vscode/`
- `settings.json`: format on save, ruler 110, trim whitespace, lf, `.venv` interpreter, ruff as the Python formatter with organizeImports and fixAll on save, cache folders excluded.
- `extensions.json` recommendations: Copilot + Chat, Python, Pylance, Jupyter, Ruff, dbt Power User, sqlfluff, YAML, Even Better TOML, EditorConfig, GitLens, Rainbow CSV, Markdown Mermaid.
- `mcp.example.json`: `servers` with GitHub remote MCP (`"type": "http"`, `"url": "https://api.githubcopilot.com/mcp/"`) and a placeholder stdio `warehouse-readonly` server whose token comes from a `promptString` input with `password: true`. Real `mcp.json` is gitignored.

## 8. `config/`
- `environments.yaml`:
  - `default_environment: sandbox`
  - environments `sandbox` (read_only), `dev` (dev_write, still confirmation), `test` (read_only), `prod` (production, CI/CD only), each with platform, connection_name, role and warehouse placeholders, databases and deploy_via
  - `other_systems` for orchestrator, BI, ticketing and ML tracking, each with `url_env` and `access: read_only`
  - a header explaining the access levels, and that unlisted environments = production
- `connections.toml.example`: Snowflake-style top-level sections `[sandbox]` (externalbrowser), `[dev]` (`SNOWFLAKE_JWT` + `private_key_file` in secrets/), `[prod_readonly]`. All placeholders. Header: copy to `secrets/`, never commit.
- `profiles.yml.example`: a dbt profile using `env_var()` for everything, a Snowflake dev output with a personal schema, and commented examples for BigQuery, Databricks and Postgres. Header: copy to `secrets/` and set `DBT_PROFILES_DIR`.

## 9. `secrets/`, `projects/`, `traces/`, `scratch/`
- `secrets/README.md`: what goes here, everything gitignored, agents may only check existence, prefer a secret manager, never sync to cloud drives.
- `projects/README.md`: clone repos here, each keeps its own git, read the repo README/AGENTS first, propose an AGENTS.md if missing, record repos in data-landscape.
- `traces/README.md`: naming, local only, no secrets or PII.
- Add `.gitkeep` in secrets, scratch and traces.

## 10. `knowledge/` (fill-in skeletons with tables, headed "no secrets, no personal data")
- `company-context.md`: key/value table (company, industry, role, stakeholder roles, KPIs, classification scheme, regulations, approved AI tools and data allowed, ticketing keys, wiki, alert channels, on-call, change management), plus sections "Company-specific overrides" and "Things agents must know".
- `data-landscape.md`: platform capability table, environments and deploy flow, company layers and naming, source systems, key datasets (grain/owner/consumers), repositories, known gotchas.
- `glossary.md` (term | definition | implemented in | owner)
- `teams-and-owners.md` (roles and channels, not people)
- `lessons-learned.md`
- `decisions/README.md` (ADR naming and status lifecycle, plus an index table)

## 11. `templates/`
- `trace.md`: header (date, harness/model, start/end with TZ, total elapsed, token counts or "not available (<reason>)", never estimated), Request, Assumptions, Actions table (#, start, end, duration, action, result), Approvals table, Outcome.
- `adr.md`: status, date, deciders, context, options table, decision, consequences.
- `data-contract.yaml`:
  - metadata (owner, classification, contains_pii)
  - location and grain
  - primary_key and schema entries (type, nullable, pii, constraints)
  - sla, quality_checks, change_policy and consumers
- `source-onboarding.md`, `runbook.md` (health-check SQL, common failures table, rerun/backfill with confirmation, rollback, escalation), `incident-report.md` (severity, timeline, root cause, action items, lessons), `analysis-brief.md` (answer first, evidence, assumptions, reproducibility), `model-card.md`, `experiment-log.md`, `dashboard-spec.md`, `handover.md` (generic note, Mermaid flow, sections 1–9), `status-report.md` (RAG, highlights, progress, risks, incidents, asks).

## 12. `scripts/`
- `bootstrap.ps1` (Windows PowerShell 5.1-compatible) and `bootstrap.sh`. Both are idempotent:
  1. copy `.env.example`→`.env` only if missing
  2. create `.venv` and pip install `pre-commit ruff sqlfluff pyyaml`
  3. `git init -b main` if needed
  4. `pre-commit install`
  5. run `check-workspace.py`
  6. print the next steps
- `new-trace.ps1 -Topic <kebab> [-Harness copilot]` and `new-trace.sh <topic> [harness]`: create `traces/YYYY-MM-DD_<harness>_<topic>.md` from the template, filling in the date, harness and start time with TZ. Don't overwrite.
- `check-workspace.py` (stdlib + optional pyyaml; exit 1 on problems):
  - required files exist
  - every skill has frontmatter, `name` == folder, a description, and is listed in AGENTS.md
  - agents and prompts have `description`; instructions have `applyTo`
  - all JSON/TOML (including `*.toml.example`) and YAML parse
  - secret-pattern scan (private key headers, AWS AKIA, GitHub/Slack tokens, `password|secret|token|api_key = <16+ chars>`), skipping `.git .venv projects secrets traces scratch` and `.env`
  - if it's a git repo: `git check-ignore -q --no-index` confirms `.env`, `secrets/connections.toml`, `secrets/key.p8`, `traces/x.md`, `scratch/x.py` and `data.csv` are ignored
  - prints counts of skills, agents, prompts and instruction files

## Verify (run and fix until clean)
1. Run `scripts/bootstrap.ps1` (Windows) or `scripts/bootstrap.sh`. This runs git init, creates the venv, installs pre-commit, and runs the validator.
2. `python scripts/check-workspace.py` → must print `OK: workspace is valid` with skills=15 agents=7 prompts=10 instruction_files=11.
3. `git add -A` then `.venv` python `-m pre_commit run --all-files` → every hook must pass (fix files, not hooks). Run it twice if the first run auto-fixes files.
4. `git ls-files` must not list `.env`, secrets, traces, data files or `.venv`.
5. Report the final tree, the file count and the validation output. Do **not** commit or push without asking me (two-step confirmation).
