---
description: "Create or change a dbt model with tests, docs and validation evidence."
---

Use the `dbt-analytics-engineering` and `data-modeling` skills.

Model: ${input:model:model name and purpose}

1. Read the project conventions and similar models. State the layer, **grain**, primary key and materialisation.
2. Write the SQL (following `.github/instructions/sql.instructions.md`) and the YAML (description, column docs, tests, a contract if it's a public mart).
3. Run the safe checks: `dbt parse`, `dbt compile -s <model>`. Ask before any `dbt build/run` against a shared target.
4. Validate: tests pass, row counts, comparison with the existing or prod version.
5. Draft the PR description with the evidence and the downstream impact (`dbt ls -s <model>+`).
