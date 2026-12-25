---
name: orchestration
description: "Build, debug or review scheduled data workflows in Airflow, Dagster, Prefect, Azure Data Factory, AWS Step Functions, Snowflake tasks/dynamic tables or Databricks Workflows. Use when: creating a DAG/job; setting schedules, dependencies, retries, SLAs; debugging failed or stuck runs; designing backfills; migrating schedulers."
argument-hint: "DAG/job name or the workflow to build"
---

# Orchestration

## Design rules
- Tasks are **idempotent** and **atomic**: the same logical date gives the same result, and a rerun is safe.
- Parameterise by logical or data interval, not `now()`. This makes backfills trivial.
- Keep heavy compute in the warehouse or Spark. The orchestrator only coordinates.
- Make dependencies explicit (sensors, datasets/assets, or task dependencies). Avoid time-based guessing.
- Retries: 2–3 with exponential backoff for transient errors. Never retry non-idempotent steps blindly.
- Timeouts on every task. SLA or freshness alerts to an owned channel.
- Use the orchestrator's connections or secret backend for secrets, never variables in code.
- Use `catchup`/backfill behaviour deliberately. Set `max_active_runs` to protect the warehouse.

## Debugging a failed run (read-only first)
1. Get the run ID, the failing task, the first error in the logs (not the last), and the attempt number.
2. Classify the failure:
   - data (bad input)
   - code (recent deploy? `git log`)
   - infra (timeouts, quotas)
   - upstream (late or missing source)
   - permissions
3. Check the warehouse query history for the failing query and its error.
4. Propose the fix plus a rerun plan (which tasks and dates). Reruns, clears and triggers are remote writes, so the two-step confirmation applies.
5. Document it in the runbook. If it recurs, add a test or alert.

## Checklist for a new job
- [ ] Owner, schedule, SLA, retries, timeout, alerts
- [ ] Idempotent, parameterised by interval
- [ ] Backfill tested on dev for a small range
- [ ] Runbook written
