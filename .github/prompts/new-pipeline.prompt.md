---
description: "Design and build a new data pipeline from a source to a usable mart."
---

Use the `data-pipeline-engineering` skill.

Source: ${input:source:source system and objects}
Target / consumers: ${input:target:target layer, mart, consumers}

1. Run read-only discovery: similar pipelines in `projects/`, conventions in `knowledge/data-landscape.md`, and a source profile (keys, volume, change tracking, deletes).
2. Fill `.github/skills/data-pipeline-engineering/references/pipeline-checklist.md` and show me the design. Wait for my OK.
3. Implement raw → staging → mart, plus tests and orchestration.
4. Validate in dev: counts, PK uniqueness, reconciliation. Show the evidence.
5. Prepare the PR description (`.github/pull_request_template.md`) and the runbook (`templates/runbook.md`).
Any remote write goes through the two-step confirmation.
