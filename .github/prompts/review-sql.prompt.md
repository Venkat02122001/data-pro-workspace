---
description: "Review SQL/dbt changes for correctness, quality, security and cost."
---

Act as the **reviewer** agent (`.github/agents/reviewer.agent.md`). Read-only.

Scope: ${input:scope:files, PR, or 'current changes'}

Check against `.github/instructions/sql.instructions.md`, `data-modeling.instructions.md` and `data-quality.instructions.md`. Return the findings table and a verdict. Where useful, include read-only validation queries (fan-out, PK uniqueness, reconciliation) that I can run.
