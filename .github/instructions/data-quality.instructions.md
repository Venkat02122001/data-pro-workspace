---
description: "Minimum data quality tests and validation evidence required for any data change."
applyTo: "**/*.{sql,yml,yaml,py}"
---

# Data quality

## Minimum tests per model or table

| Check | Where |
|---|---|
| Primary key `unique` and `not_null` | Every model |
| `relationships` (foreign key exists in the parent) | Facts → dimensions |
| `accepted_values` | Status/type/category columns |
| Freshness (`loaded_at` within SLA) | Every source |
| Row count or volume anomaly | Sources and key marts |
| Business rules (for example `amount >= 0`, `end_at >= start_at`) | Where relevant |

Tools, in order of preference: whatever the company uses → dbt tests / `dbt-expectations` → Great Expectations / Soda → custom SQL assertions.

## Validation evidence for every change (put it in the PR)

1. Row counts before and after (by key partitions or dates).
2. Primary key uniqueness on the new output.
3. Reconciliation against the source or the previous version: totals of key measures, plus a sample of diffs.
4. Null-rate changes on critical columns.
5. Downstream impact: list the dependent models, dashboards and consumers (lineage).

## Severity

- `error`: blocks deploy or pipeline (PK violations, broken relationships on critical facts).
- `warn`: alerts but does not block (minor freshness drift, small anomalies).
- Every alert has an owner and a runbook (`templates/runbook.md`).

## Data contracts

For producer/consumer boundaries, define a contract (`templates/data-contract.yaml`): schema, types, nullability, semantics, SLA, owner, and change policy. Breaking changes require versioning and notice to consumers.
