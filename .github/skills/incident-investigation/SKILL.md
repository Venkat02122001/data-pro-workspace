---
name: incident-investigation
description: "Investigate production incidents: failed or late pipelines, wrong numbers on dashboards, data loss/duplication, cost spikes, access/security anomalies (unexpected logins, leaked credentials, unusual queries). Use when: something is broken or wrong in production; a stakeholder reports bad data; a security or access alert fires; writing a post-incident report."
argument-hint: "Symptom, alert or ticket"
---

# Incident investigation

## Principles
- **Read-only investigation.** Preserve evidence. No fixes without the two-step confirmation.
- Communicate early: an acknowledgement and impact statement within minutes, then regular updates.
- Separate the **mitigation** (stop the bleeding) from the **root-cause fix**.

## Workflow
1. **Triage:**
   - What is broken?
   - Since when?
   - Who is impacted (consumers, dashboards, customers)?
   - Severity (P1–P4)?
2. **Timeline:** collect timestamps from alerts, the orchestrator run history, warehouse query history, deploy history (`git log`, CI runs), and source-system changes.
3. **Hypotheses:** list them, then test them cheapest-first with read-only queries. Record the evidence for each (supported or rejected).
4. **Scope:** affected tables, partitions/dates, keys and downstream assets (lineage).
5. **Mitigate:** propose options (pause a schedule, roll back a deploy, notify consumers, mark data as stale). Each requires confirmation.
6. **Fix and verify** with data quality evidence. Backfill the affected range if needed (`data-pipeline-engineering` backfill section).
7. **Post-incident report** (`templates/incident-report.md`): blameless; the timeline, root cause, contributing factors, and action items with owners.

## Security and access incidents
- Treat as P1. Do not alert the potential actor. Do not delete anything.
- Check (read-only):
  - login history and auth methods
  - query history for the user or role
  - grants and role changes
  - network policy hits
  - data egress (unloads, shares, large result downloads)
- If credentials may be exposed, recommend immediate rotation or revocation (via the user, with confirmation) and escalate to the security team.
- Keep the evidence queries and results summary in the report. No secrets, and minimal PII.
