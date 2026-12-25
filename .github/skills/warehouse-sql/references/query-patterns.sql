-- Reusable read-only query patterns (ANSI/Snowflake-flavoured).
-- Placeholder names to replace: db_name.schema_name.table_name, key_col, col_name, ts_col,
-- join_col, updated_at, tiebreaker_col, dim_col, measure_col, old_table, new_table.

-- 1) Candidate key uniqueness check
SELECT
    COUNT(*) AS row_count,
    COUNT(DISTINCT t.key_col) AS distinct_keys,
    COUNT(*) - COUNT(DISTINCT t.key_col) AS duplicate_rows
FROM db_name.schema_name.table_name AS t;

-- 2) Show the duplicates
SELECT
    t.key_col,
    COUNT(*) AS n
FROM db_name.schema_name.table_name AS t
GROUP BY t.key_col
HAVING COUNT(*) > 1
ORDER BY n DESC
LIMIT 20;

-- 3) Column profile (null rate, cardinality)
SELECT
    COUNT(*) AS row_count,
    COUNT(t.col_name) AS non_null,
    1 - COUNT(t.col_name) / NULLIF(COUNT(*), 0) AS null_rate,
    COUNT(DISTINCT t.col_name) AS distinct_values,
    MIN(t.col_name) AS min_value,
    MAX(t.col_name) AS max_value
FROM db_name.schema_name.table_name AS t;

-- 4) Daily volume trend (freshness and anomalies)
SELECT
    DATE_TRUNC('day', t.ts_col) AS load_day,
    COUNT(*) AS row_count
FROM db_name.schema_name.table_name AS t
WHERE t.ts_col >= DATEADD('day', -30, CURRENT_DATE())
GROUP BY load_day
ORDER BY load_day;

-- 5) Join fan-out check
WITH joined AS (
    SELECT a.key_col
    FROM db_name.schema_name.table_a AS a
    LEFT JOIN db_name.schema_name.table_b AS b
        ON a.join_col = b.join_col
)

SELECT
    COUNT(*) AS rows_after_join,
    COUNT(DISTINCT joined.key_col) AS distinct_keys
FROM joined;

-- 6) Latest record per key (dedupe)
SELECT t.*
FROM db_name.schema_name.table_name AS t
QUALIFY ROW_NUMBER() OVER (
    PARTITION BY t.key_col
    ORDER BY t.updated_at DESC, t.tiebreaker_col DESC
) = 1;

-- 7) Reconcile two versions of a table (old vs new)
WITH old_version AS (
    SELECT
        o.dim_col,
        SUM(o.measure_col) AS total
    FROM db_name.schema_name.old_table AS o
    GROUP BY o.dim_col
),

new_version AS (
    SELECT
        n.dim_col,
        SUM(n.measure_col) AS total
    FROM db_name.schema_name.new_table AS n
    GROUP BY n.dim_col
)

SELECT
    COALESCE(ov.dim_col, nv.dim_col) AS dim_value,
    ov.total AS old_total,
    nv.total AS new_total,
    nv.total - ov.total AS diff
FROM old_version AS ov
FULL OUTER JOIN new_version AS nv
    ON ov.dim_col = nv.dim_col
WHERE ov.total IS DISTINCT FROM nv.total
LIMIT 50;
