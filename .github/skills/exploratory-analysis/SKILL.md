---
name: exploratory-analysis
description: "Explore datasets and answer business questions with data: profiling, EDA, cohort/funnel/retention analysis, segmentation, A/B test readouts, root-cause of metric changes. Use when: someone asks 'why did X change', 'how many', 'what drives'; profiling a new table; preparing an analysis brief or insight deck."
argument-hint: "Business question or dataset"
---

# Exploratory analysis

## Workflow
1. **Frame the question** with `templates/analysis-brief.md`:
   - the decision it informs
   - the metric definition
   - the population, time window and comparison
   - what would change the decision
2. **Find trusted data.** Use certified marts or the semantic layer before raw tables. Check the definitions in `knowledge/glossary.md`.
3. **Profile:** grain, row counts, date coverage, null rates, distributions, outliers, and duplicates (`warehouse-sql/references/query-patterns.sql`).
4. **Analyse:** start simple (counts, rates, trends), then segment. For metric changes, decompose into mix vs rate effects. Check seasonality, data issues and tracking changes first.
5. **Stats hygiene:**
   - report sample sizes and confidence intervals
   - avoid p-hacking: define the test up front
   - correct for multiple comparisons
   - correlation ≠ causation; say so
6. **Sanity-check** the totals against a known source (finance report, dashboard).
7. **Communicate:**
   - Lead with the answer, then supporting evidence.
   - Label charts.
   - Write down the assumptions and limitations.
   - Give recommendations with confidence levels.
   - Keep raw PII out.

## Tools
SQL in the warehouse for heavy lifting. Use `duckdb`/`polars`/`pandas` locally on small extracts. Visualise with `matplotlib`/`seaborn`/`plotly`. Use notebooks per `.github/instructions/notebooks.instructions.md`.

## Pitfalls
- Simpson's paradox.
- Survivorship bias.
- Partial current periods in trends (exclude today or the incomplete week).
- Time zone day boundaries.
- Comparing metrics with different definitions.
