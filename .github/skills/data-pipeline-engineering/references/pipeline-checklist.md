# Pipeline design checklist

Copy into the ticket, PR or ADR and fill in.

## Source
- [ ] System / owner / contact team:
- [ ] Access method (API / JDBC / files / CDC / data share / event stream):
- [ ] Auth method (secret name only):
- [ ] Volume (rows/day, GB/day), history size:
- [ ] Primary key(s):
- [ ] Change tracking column (verified reliable?):
- [ ] Delete semantics (hard / soft / tombstone / none):
- [ ] Known quality issues:

## Load
- [ ] Type: full / incremental watermark / CDC / merge
- [ ] Lookback window for late data:
- [ ] Idempotency: rerun same window → same result? How?
- [ ] Schema evolution: fail / add columns / ignore (+ alert)
- [ ] File formats / compression / partitioning:

## Target
- [ ] Environment(s) & objects (db.schema.table) per layer:
- [ ] Grain of each model:
- [ ] Clustering / partitioning:
- [ ] Access roles / masking / tags:

## Orchestration
- [ ] Tool & DAG/job name:
- [ ] Schedule or trigger:
- [ ] Dependencies upstream/downstream:
- [ ] Retries (count, backoff), timeout:
- [ ] SLA & alert channel:

## Quality
- [ ] Tests: PK, not_null, relationships, accepted_values, freshness, volume
- [ ] Reconciliation method vs source:

## Operations
- [ ] Runbook link:
- [ ] Cost estimate (compute + storage):
- [ ] Backfill plan:
- [ ] Rollback plan:
- [ ] Consumers notified:
