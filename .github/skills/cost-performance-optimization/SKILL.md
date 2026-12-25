---
name: cost-performance-optimization
description: "Reduce warehouse/lakehouse cost and improve query and pipeline performance (Snowflake credits, BigQuery bytes, Databricks DBUs, Redshift). Use when: costs spiked; queries or models are slow; choosing warehouse sizes, clustering, partitioning, materialisations; reviewing usage dashboards."
argument-hint: "Query/model/warehouse or cost symptom"
---

# Cost and performance optimisation

## Workflow
1. **Measure first** (read-only):
   - the top queries, users, warehouses and jobs by cost over 7 and 30 days (usage views: Snowflake `ACCOUNT_USAGE.QUERY_HISTORY`/`WAREHOUSE_METERING_HISTORY`, BigQuery `INFORMATION_SCHEMA.JOBS`, Databricks system tables)
   - the trend and when it started
2. **Find the biggest lever.** Usually a few queries or jobs drive most of the cost.
3. **Diagnose with the query profile:**
   - bytes scanned vs returned
   - partition pruning
   - spills to disk
   - exploding joins
   - repeated identical queries
4. **Fixes, in order of effort:**
   - filter on partition or cluster keys
   - select only the needed columns
   - fix fan-out joins
   - pre-aggregate
   - incremental instead of full refresh
   - right-size the warehouse or cluster
   - auto-suspend and auto-resume
   - result caching
   - clustering, partitioning or search optimisation
   - materialised views
   - review schedules (does it need to run hourly?)
5. **Estimate the savings,** propose the change (configuration changes are remote writes, so the two-step confirmation applies), and verify after the change with the same metrics.
6. **Guardrails:** resource monitors and budgets, query timeouts, and alerts on anomalies.

## Pitfalls
- Upsizing a warehouse for a query that is slow due to bad joins.
- Clustering small or rarely filtered tables.
- Dynamic tables or materialised views with a too-low lag that refresh constantly.
- Dev environments left running.
