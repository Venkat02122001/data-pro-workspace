---
name: dbt-analytics-engineering
description: "Build and maintain dbt projects: sources, staging/intermediate/mart models, tests, snapshots, macros, docs, exposures, CI (slim CI, state:modified). Use when: creating or changing a dbt model; adding tests or docs; debugging dbt compile/run errors; setting up dbt CI; refactoring dbt lineage."
argument-hint: "Model name / source / ticket"
---

# dbt analytics engineering

## Workflow
1. Read the project's `dbt_project.yml`, `packages.yml`, folder conventions and existing similar models. Follow them.
2. **Sources:** declare them in `models/staging/<source>/_<source>__sources.yml`, with `loaded_at_field` and `freshness`.
3. **Staging:** one model per source table, `stg_<source>__<entity>.sql`. Only rename, cast, clean and dedupe.
4. **Intermediate/marts:** use `ref()` only, never hard-coded names. Declare the grain. Choose the materialisation deliberately (view → table → incremental).
5. **YAML per folder:** description for every model and key column. Tests: `unique` + `not_null` on the PK, `relationships`, `accepted_values`, and `dbt_utils`/`dbt_expectations` where useful. Use model contracts on public marts.
6. **Incremental models:** `unique_key`, `incremental_strategy` (merge/delete+insert/insert_overwrite), a lookback on `is_incremental()`, `on_schema_change` set explicitly.
7. **Local checks (safe):**
   - `dbt parse`
   - `dbt compile -s <model>`
   - `dbt ls -s <selector>`
   - `dbt build -s <model>+` against **your personal dev target only** (if the dev target is shared, this is a remote write and needs confirmation)
8. **Evidence:** test results, row counts, and a comparison against prod (`audit_helper`'s `compare_relations` or `query-patterns.sql` #7).
9. Open a PR. CI runs `dbt build --select state:modified+ --defer --state <prod-manifest>`.

## Commands that are remote writes (two-step confirmation)
`dbt run`/`build`/`seed`/`snapshot`/`run-operation` against any shared target, `--full-refresh` anywhere shared.

## Pitfalls
- `--full-refresh` on large incrementals (cost, plus loss of history in snapshots).
- Snapshots on sources without reliable `updated_at` (use the `check` strategy).
- Circular refs via ephemeral models.
- Tests that pass because filters exclude everything.
- Jinja logic that hides the SQL. Keep macros small and documented.
