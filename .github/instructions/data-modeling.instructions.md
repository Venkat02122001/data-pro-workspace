---
description: "Data modelling layers, naming conventions, keys and history handling."
applyTo: "**/*.{sql,yml,yaml,py}"
---

# Data modelling and naming

The company's own conventions (recorded in `knowledge/data-landscape.md`) **override** these defaults. Check there first.

## Layers (default: medallion / dbt-style)

| Layer | Prefix / schema | Purpose | Rules |
|---|---|---|---|
| Raw / bronze | `raw_` / `RAW` | As landed from the source | Append-only, no transforms, add `_loaded_at` and `_source` metadata |
| Staging | `stg_<source>__<entity>` | 1:1 with source tables | Rename, cast, light cleaning, dedupe. No joins |
| Intermediate | `int_<entity>_<verb>` | Reusable business logic | Joins, pivots, enrichment. Not exposed to BI |
| Marts / gold | `fct_<process>`, `dim_<entity>` | Business-facing models | Documented, tested, stable contracts |
| Reporting | `rpt_` / `agg_` | Pre-aggregated for BI | Only when performance requires |

## Naming

- `snake_case`, singular entity names for dimensions (`dim_customer`), and plural or event names for facts (`fct_orders`).
- Keys: `<entity>_id` for natural or business keys, `<entity>_sk` for surrogate keys (hash of business keys).
- Booleans: `is_`/`has_`. Timestamps: `_at` (UTC). Dates: `_date`. Amounts: `_amount` plus a currency column.
- Avoid reserved words and abbreviations nobody outside the team understands.

## Design rules

- Declare the **grain** of every model, and test the uniqueness of its primary key.
- Slowly changing dimensions: SCD2 with `valid_from`, `valid_to`, `is_current`. Use snapshots for sources without history.
- Facts reference dimensions by surrogate key. Unknown members map to a default `-1`/`'unknown'` row, never NULL.
- Soft deletes: carry `is_deleted` and `deleted_at`. Never silently drop rows.
- Use incremental or dynamic tables only when full refresh is too slow or expensive, and document the incremental strategy and lookback window.
- Every mart has an owner, a description, column descriptions and tests (`data-quality.instructions.md`).
