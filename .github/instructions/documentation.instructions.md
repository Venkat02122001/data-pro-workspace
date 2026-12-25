---
description: "Documentation standards for READMEs, runbooks, handovers and knowledge files."
applyTo: "**/*.md"
---

# Documentation

- Write for the next engineer: what it is, why it exists, how to run it, how to troubleshoot it, and who owns it.
- Keep docs generic and portable. Do not include personal local paths, personal accounts, laptop-specific setup or secrets.
- Keep related pages for one project under a single parent page or folder.
- Every repo README has: purpose, architecture sketch (Mermaid allowed), setup, how to run and test, deploy process, owners, and links.
- Use templates from `templates/` (ADR, runbook, handover, incident report, model card, analysis brief).
- Prefer tables and checklists over prose. Use relative links between docs.
- Date-stamp decision and status documents. Mark assumptions explicitly.
- Update docs in the same PR as the behaviour change.
