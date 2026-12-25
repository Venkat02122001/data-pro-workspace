---
name: onboarding-new-company
description: "First 30/60/90 days at a new company or team: access checklist, mapping the data landscape, learning conventions, filling the knowledge/ folder, configuring environments and connections, finding quick wins. Use when: starting a new job or project; setting up this workspace for a new employer; 'help me understand this data platform'."
argument-hint: "Company/team or area to map"
---

# Onboarding at a new company

## Week 1: access and setup
- [ ] Laptop, SSO, VPN, password manager, MFA
- [ ] Git hosting access + commit signing set up (`git-workflow.instructions.md`)
- [ ] Warehouse access: personal **read-only** role first; dev/sandbox environment
- [ ] Orchestrator, BI tool, catalog, ticketing, wiki, chat channels, on-call tool
- [ ] Approved AI tools and data policies (what can be sent to which AI service?) → record in `knowledge/company-context.md`
- [ ] Run `scripts/bootstrap.*`, fill `config/environments.yaml`, create `secrets/` files from `config/*.example`
- [ ] Clone the main repos into `projects/`. Read each README, CONTRIBUTING and AGENTS file.

## Weeks 1–3: map the landscape (read-only)
1. **Business:** the company model, key metrics and KPIs, top stakeholders and their decisions → `company-context.md`, `glossary.md`.
2. **Platform:**
   - warehouse(s), databases and schemas
   - ingestion tools
   - transformation (dbt?)
   - orchestration, BI, catalog, ML platform
   - CI/CD and environments
   → `data-landscape.md`
3. **Conventions:** naming, layers, branching and deploy flow, testing standards, code owners. Record the overrides to the generic rules in `data-landscape.md`.
4. **Inventory (read-only metadata queries):** databases and schemas with sizes, the most-queried tables, the most expensive jobs, failing jobs, and data quality hot spots.
5. **People and owners:** teams and roles responsible for each domain (roles, not personal data) → `teams-and-owners.md`.

## Weeks 3–6: first contributions
- Pick small, visible wins: fix a flaky job, add missing tests or docs, speed up a slow dashboard.
- Write ADRs for any decision. Log lessons in `knowledge/lessons-learned.md`.

## Output
Fully filled `knowledge/` files, `config/environments.yaml`, and a 30/60/90 plan. Review the filled files with the user before saving anything sensitive (and never save secrets).
