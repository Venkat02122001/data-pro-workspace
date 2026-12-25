---
description: "Profile and explore a dataset (read-only) and summarise what it can answer."
---

Use the `exploratory-analysis` and `warehouse-sql` skills. Read-only.

Dataset: ${input:dataset:db.schema.table or source}
Question (optional): ${input:question:business question}

1. Metadata: columns, types, size, last altered, comments or tags.
2. Grain: candidate key uniqueness.
3. Profile: date coverage, daily volume trend, null rates, cardinality, top values, and outliers on key columns (bounded queries, no PII in output).
4. Relationships: likely joins to known dimensions, with fan-out checks.
5. Summary: what the table is, its grain, data quality issues, what questions it can and cannot answer, and suggested next steps. Propose additions to `knowledge/data-landscape.md`.
