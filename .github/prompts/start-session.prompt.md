---
description: "Start a work session: read rules, load company context, create today's trace file."
---

1. Read `AGENTS.md` and `knowledge/company-context.md`.
2. Create a trace from `templates/trace.md` at `traces/YYYY-MM-DD_<harness>_<topic>.md` (or run `scripts/new-trace.ps1 -Topic <topic>` / `scripts/new-trace.sh <topic>`). Record the start time with timezone.
3. Topic for this session: ${input:topic:short-kebab-topic}
4. Summarise in ≤ 5 bullets: the relevant rules for this topic, the skills that apply, the environments that are likely involved and their access levels (`config/environments.yaml`).
5. Ask me for the task details if they are not already given.
