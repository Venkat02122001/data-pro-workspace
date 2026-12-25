---
name: data-modeling
description: "Design analytical data models: layers (medallion/dbt), dimensional modelling (facts, dimensions, bridge tables), keys, grain, SCD types, data vault basics, semantic/metric layers. Use when: designing new marts; deciding grain or keys; handling history (SCD2); modelling many-to-many; reviewing a model design."
argument-hint: "Business process or entity to model"
---

# Data modelling

## Workflow (Kimball-style, adapted)
1. **Business process.** Which process are we measuring (orders, sessions, claims)? Who uses it, and for which decisions?
2. **Grain.** One row per what? Write it down before anything else. This is the most important decision.
3. **Dimensions.** Who, what, where, when, why, how. Identify conformed dimensions that are already in `knowledge/data-landscape.md`.
4. **Facts.** Measures at that grain: additive, semi-additive (balances) or non-additive (ratios: store numerator and denominator).
5. **Keys.** Hash surrogate keys from business keys plus source. Use an unknown member row for missing references.
6. **History.**
   - SCD1: overwrite.
   - SCD2: `valid_from`/`valid_to`/`is_current`.
   - Snapshot facts: periodic.
   - Accumulating snapshots: pipelines with milestones.
7. **Edge cases.** Many-to-many (bridge tables), late-arriving dimensions, multi-currency and time zones, soft deletes.
8. **Document** with an ERD (Mermaid `erDiagram`), the grain, keys, owners and refresh. Record trade-offs in an ADR.

## Choosing a pattern
| Need | Pattern |
|---|---|
| BI self-service, stable metrics | Star schema marts + semantic layer |
| Many sources, auditability, frequent change | Data vault (hubs/links/satellites) → marts |
| ML features | Entity-level wide tables / feature store, point-in-time correct |
| Simple, small scale | One Big Table per use case (document the grain!) |

## Checklist
- [ ] The grain is stated, and PK uniqueness is tested.
- [ ] No fan-out joins between facts at different grains.
- [ ] Metrics are defined once (semantic layer or mart), not in each dashboard.
- [ ] Naming follows `data-modeling.instructions.md` or company overrides.
