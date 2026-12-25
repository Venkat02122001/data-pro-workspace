---
name: bi-dashboards
description: "Define metrics and build or review dashboards and semantic layers (Power BI, Tableau, Looker/LookML, Sigma, Superset, Metabase, dbt Semantic Layer). Use when: creating a dashboard; defining a KPI; numbers differ between reports; dashboard is slow; BI tool API automation."
argument-hint: "Dashboard / KPI / BI tool"
---

# BI and dashboards

## Workflow
1. **Spec first** (`templates/dashboard-spec.md`):
   - audience and decisions
   - KPIs with exact definitions (numerator, denominator, filters, grain, time zone)
   - refresh cadence
   - access and row-level security
2. **Single source of truth:** the metric logic lives in the mart or semantic layer, not in dashboard calculated fields. Reuse certified datasets.
3. **Build:** most important KPIs top-left, then trends, then breakdowns, then detail. Consistent date filters. Show the "data as of" timestamp.
4. **Validate:** reconcile each KPI against the mart query and a trusted report. Test the RLS with test users or roles.
5. **Performance:** use pre-aggregated or extract tables for heavy visuals, limit high-cardinality filters, and check the generated SQL.
6. **Publish** via the company's promotion process (dev → prod workspace). Record the owner and the documentation link.

## BI APIs
- Use the tool's REST API with credentials from `.env` or `secrets/` (names only in output). `GET` calls are reads. Create, update and delete calls are remote writes and need the two-step confirmation.
- Record the API base URLs and auth approach in `knowledge/data-landscape.md`.

## When numbers don't match
Compare the definitions (filters, time zone, grain, currency), refresh times, RLS context, and whether either side uses a sampled or cached extract.
