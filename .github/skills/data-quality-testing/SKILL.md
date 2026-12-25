---
name: data-quality-testing
description: "Add or review data quality checks, data contracts, reconciliation and anomaly detection (dbt tests, Great Expectations, Soda, custom SQL). Use when: adding tests to models; investigating suspicious numbers; validating a migration or refactor; defining a data contract; setting up freshness/volume monitoring."
argument-hint: "Table/model to test or the data issue observed"
---

# Data quality testing

## Workflow
1. **Identify the critical data elements:** PKs, join keys, money/measure columns, status fields, timestamps used for incremental loads.
2. **Apply the minimum test set** from `.github/instructions/data-quality.instructions.md`.
3. **Add business rules** with the owner: valid ranges, cross-field rules, and referential expectations.
4. **Monitoring:** freshness SLAs per source, and volume anomaly checks (for example today vs the trailing 7-day median ± X%). Alert the owner.
5. **For migrations or refactors, reconcile** old vs new: row counts per partition, sums of measures, full-row hash comparison on a sample, and lists of missing or extra keys.
6. **Contracts:** create `templates/data-contract.yaml` for shared datasets. Enforce it in CI (dbt model contracts or schema checks).
7. **Report** with a table of check → result → evidence query. Keep failing rows out of chat if they contain PII (show counts and keys only).

## Triage for a failing test
1. Is the test right? (Check the filter, severity and recent logic changes.)
2. When did it start? (Volume and freshness history, git log, upstream deploys.)
3. What is the scope? (Affected keys, dates and downstream consumers.)
4. Fix at the source of the problem. Never "fix" by loosening the test without the owner's agreement.
