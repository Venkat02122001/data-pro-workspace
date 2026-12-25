---
description: "PII, data classification, access control and compliance rules."
applyTo: "**"
---

# Privacy and governance

- Know the classification of the data you touch (public / internal / confidential / restricted). Record the company's scheme in `knowledge/company-context.md`.
- PII examples: names, emails, phones, addresses, government IDs, IPs, device IDs, precise location, and free-text fields. Treat these as restricted by default.
- Minimise: select only the needed columns, aggregate where possible, and hash or mask identifiers in outputs and extracts.
- Never copy production PII to dev, sandbox, laptops, notebooks or external tools unless an approved process exists (masked clones, synthetic data).
- Never paste data samples containing PII into AI chats, tickets, docs, traces or commits.
- Respect masking policies, row access policies and tags. Never request or use elevated roles to bypass them.
- Retention and deletion: follow the company policy (GDPR/CCPA/HIPAA/etc. as applicable). Pipelines must support deletion requests where required.
- Lineage and ownership: every dataset has a documented owner and purpose. New datasets go through the company's data catalog or registration process.
- Treat security incidents (unexpected access, leaked credentials, anomalous queries) as P1: stop, preserve evidence, notify the user and the security team. See the `incident-investigation` skill.
