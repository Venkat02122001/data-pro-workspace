---
name: warehouse-sql
description: "Write, debug, optimise or review SQL on cloud warehouses and databases (Snowflake, BigQuery, Databricks SQL, Redshift, Postgres, SQL Server, DuckDB). Use when: answering a question with SQL; writing transformations; fixing wrong results or duplicates; slow or expensive queries; reviewing SQL in a PR; exploring schemas and metadata."
argument-hint: "Question to answer, or SQL / table to work on"
---

# Warehouse SQL

## Workflow
1. **Find the context.** Which environment (see `config/environments.yaml`; default to the lowest non-prod read-only one), and which database, schema and tables. Use metadata queries (`INFORMATION_SCHEMA`, `SHOW`, `DESCRIBE`) before data queries.
2. **Understand the grain** of each table: run uniqueness checks on candidate keys with `LIMIT` or aggregates.
3. **Write** following `.github/instructions/sql.instructions.md`: CTEs, an explicit grain comment, explicit joins, and NULL handling.
4. **Check correctness:**
   - row counts at each CTE step
   - join fan-out (`COUNT(*)` vs `COUNT(DISTINCT key)`)
   - totals reconciliation against a known number
   - edge cases (NULLs, time zones, duplicates)
5. **Check performance** for heavy queries: `EXPLAIN` or the query profile. Look for partition pruning, spills and exploding joins.
6. **Present** the SQL, the result (≤ 20 rows, no PII), the assumptions, and how it was verified.

## Read-only reminder
Only `SELECT`/`SHOW`/`DESCRIBE`/`EXPLAIN` without confirmation. Everything else follows the two-step confirmation in `AGENTS.md`.

## Dialect notes
- Snowflake: `QUALIFY`, `FLATTEN`, `TRY_CAST`, `IFF`, `ACCOUNT_USAGE` (latency ~45 min to 3 h), time travel `AT/BEFORE`.
- BigQuery: backtick names, `SAFE_CAST`, `QUALIFY`, partition filters required on large tables, `INFORMATION_SCHEMA.JOBS` for cost.
- Databricks: Delta `MERGE`, `OPTIMIZE`/`ZORDER`, `DESCRIBE HISTORY`, Unity Catalog three-part names.
- Postgres: `DISTINCT ON`, no `QUALIFY` (use a subquery), `EXPLAIN (ANALYZE, BUFFERS)` (note: `ANALYZE` executes the query).

## References
- `references/query-patterns.sql`
