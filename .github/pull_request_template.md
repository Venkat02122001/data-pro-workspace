## What
<!-- One-paragraph summary of the change. Ticket: KEY-123 -->

## Why
<!-- Business/technical reason. Link ADR if any. -->

## How
<!-- Approach, key design choices (grain, load type, materialisation). -->

## Validation evidence
- [ ] Tests pass (paste summary)
- [ ] Row counts before/after:
- [ ] PK uniqueness on new/changed models:
- [ ] Reconciliation vs source / previous version:
- [ ] Downstream impact checked (models, dashboards, consumers):

## Data / ops impact
- Environments affected:
- Backfill needed? (plan + cost)
- Schedule / SLA changes:
- Breaking change for consumers? (notice sent?)

## Rollback
<!-- Exact steps to revert. -->

## Checklist
- [ ] No secrets, data files or PII in the diff / notebook outputs
- [ ] Docs / runbook / knowledge updated
- [ ] Commits signed
