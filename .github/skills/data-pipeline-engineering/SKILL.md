---
name: data-pipeline-engineering
description: "Design, build, change or review data ingestion and transformation pipelines (ELT/ETL, batch, streaming, CDC, incremental loads, file/API/database sources). Use when: adding a new source; building or modifying a pipeline; making loads incremental or idempotent; backfills; schema changes; pipeline deployment planning."
argument-hint: "Source system / target table / ticket id"
---

# Data pipeline engineering

## Inputs needed
- Source: system, access method (API, DB, files, CDC, share), volume, update pattern, and how deletes are represented.
- Target: environment, layer and schema (see `knowledge/data-landscape.md`), consumers, and the SLA (freshness, availability).
- Ownership: business owner, technical owner, and ticket.

## Workflow
1. **Discover (read-only).** Inspect existing similar pipelines in `projects/` and follow their pattern. Profile the source (row counts, keys, nulls, update timestamps).
2. **Design.** Fill `references/pipeline-checklist.md`. Decide:
   - load type: full, incremental by watermark, CDC, or merge/upsert
   - idempotency strategy and late-data lookback
   - schema-evolution policy
   - error handling and dead-lettering
   - orchestration (schedule or event, retries, SLA alerts)
3. **Show the plan** to the user. For significant choices, write an ADR (`templates/adr.md`).
4. **Implement** in layers: raw (as-is plus `_loaded_at`, `_source`) → staging (typed, deduped) → marts. Follow the `.github/instructions/sql.instructions.md` and `data-modeling` rules.
5. **Test.** Add unit tests for transforms, plus data tests (PK, not null, relationships, freshness, volume). Run them in dev.
6. **Validate.** Collect evidence per `data-quality.instructions.md`: counts, reconciliation, PK uniqueness.
7. **Deploy** only via PR and CI/CD. Remote writes go through the two-step confirmation. Never deploy to production directly.
8. **Operate.** Write a runbook (`templates/runbook.md`) and add alerts and owners. Update `knowledge/data-landscape.md`.

## Backfills
- Estimate volume and cost first. Run in bounded chunks (by date). Make each chunk idempotent.
- Pause or coordinate the downstream schedules. Validate each chunk. Keep a log of the ranges done.

## Pitfalls
- Watermarks on `updated_at` columns that the source doesn't actually maintain.
- Time zones at day boundaries.
- Hard deletes never propagated.
- `MERGE` with non-unique source keys (nondeterministic results).
- Schema drift silently dropping columns.
- Retries that duplicate appends.

## References
- `references/pipeline-checklist.md`
