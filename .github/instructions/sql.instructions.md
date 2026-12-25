---
description: "SQL style and correctness rules for warehouse SQL and dbt models."
applyTo: "**/*.sql"
---

# SQL standards

## Style (enforced by `.sqlfluff`)

- `UPPERCASE` keywords and functions, `snake_case` identifiers, trailing commas, 4-space indent.
- One column per line in `SELECT`. Use explicit `AS` for every alias.
- Use CTEs instead of nested subqueries. Name CTEs for what they contain (`orders_filtered`, not `cte1`). Put imports first, then logic, then `final`.
- Use explicit join types (`INNER JOIN`, `LEFT JOIN`), never comma joins. Qualify columns with table aliases in multi-table queries.
- No `SELECT *` in production models. It is acceptable only in ad-hoc exploration with `LIMIT`.
- No `ORDER BY` in models unless required. No positional `GROUP BY 1,2` in production code.

## Correctness

- State the **grain** in a header comment: `-- grain: one row per order_id per day`.
- Check join cardinality. Before and after any join, verify row counts or uniqueness of the join key to avoid fan-out.
- Handle `NULL`s explicitly (`COALESCE`, `IS DISTINCT FROM`). Remember that `NOT IN` with NULLs returns nothing.
- Store timestamps in UTC. Convert time zones only in the presentation layer. Name columns by type: `*_at` (timestamp), `*_date` (date).
- Use `DECIMAL`/`NUMBER` with explicit precision for money, not floats.
- Deduplicate deterministically: `QUALIFY ROW_NUMBER() OVER (PARTITION BY key ORDER BY updated_at DESC, <tiebreaker>) = 1`.
- Incremental logic must be idempotent and must handle late-arriving data (lookback window).

## Performance

- Filter early, on partition or cluster columns. Avoid functions on filtered columns that prevent pruning.
- Avoid `DISTINCT` to hide join bugs. Fix the join instead.
- Use window functions over self-joins. Pre-aggregate before joining large tables.
- Check `EXPLAIN` or the query profile for spills, exploding joins and full scans.

## Ad-hoc queries by agents

- Always `LIMIT` exploratory queries. Filter by date or partition on large tables.
- Use fully qualified names (`database.schema.object`) to avoid running against the wrong context.
