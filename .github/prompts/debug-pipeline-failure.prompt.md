---
description: "Investigate a failed/late pipeline or wrong data, read-only, and propose a fix and rerun plan."
---

Use the `incident-investigation` and `orchestration` skills. Investigate **read-only**.

Symptom: ${input:symptom:job name, error, or wrong number}

1. Triage: what, since when, impact, severity.
2. Build a timeline from the run history, query history, deploys and upstream changes.
3. List the hypotheses, test them cheapest-first, and record the evidence for each.
4. State the root cause (or the best-supported hypothesis, labelled as such) and the scope (tables, dates, consumers).
5. Propose a mitigation, a fix and a rerun or backfill plan with exact commands, then wait for confirmation.
6. Draft the incident summary (`templates/incident-report.md`).
