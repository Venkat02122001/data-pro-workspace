---
name: stakeholder-reporting
description: "Write status reports, weekly updates, handover documents, executive summaries, project proposals and technical explanations for non-technical audiences. Use when: weekly/monthly status; handing over work; summarising an analysis or incident for leadership; writing a proposal or one-pager."
argument-hint: "Audience + topic + period"
---

# Stakeholder reporting

## Principles
- Lead with the bottom line: status (🟢/🟡/🔴), the key outcome, and the decision or ask needed.
- Write for the audience: executives get impact, risk and asks; engineers get details and links.
- Use facts with evidence. Mark estimates and assumptions.
- Be compact: tables and bullets, ≤ 1 page for executives.

## Templates
- Weekly or monthly status: `templates/status-report.md`
- Handover: `templates/handover.md`
- Incident summary: `templates/incident-report.md`
- Analysis readout: `templates/analysis-brief.md`
- Decision: `templates/adr.md`

## Workflow
1. Gather the inputs: tickets closed or opened (`work-tracking`), merged PRs, deploys, incidents, and metrics.
2. Group them by outcome or theme, not by activity.
3. Write the risks and blockers with owners and dates, and the next steps.
4. Review for confidential data before sending outside the team. Sending messages or emails is a remote write.

## Handover essentials
What it is, where it lives (repos, objects, jobs), how to run, deploy and roll back, known issues, open work, contacts (roles, not personal data), and access needed. Keep it generic: no personal paths, accounts or laptop setup. Keep all pages under one parent page or folder.
