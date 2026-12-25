---
name: work-tracking
description: "Manage work items in Jira, Azure Boards, Linear or GitHub Issues: create/refine epics and stories, acceptance criteria, estimates, sprint summaries, linking PRs. Use when: writing a ticket; breaking down an initiative; querying tickets for a status report; updating ticket status via API."
argument-hint: "Ticket key / epic / query"
---

# Work tracking

## Writing good tickets
- **Title:** verb + object + context ("Add incremental load for orders from ERP").
- **Description:** problem or goal, context, scope (in/out), dependencies, and links.
- **Acceptance criteria:** testable bullets, including data quality evidence and documentation updates.
- **Data work extras:**
  - source/target objects
  - environments
  - backfill needs
  - consumers to notify
- Size: completable in ≤ 1 sprint. Split by layer or source otherwise.

## Breaking down an initiative
Initiative → epics (by outcome) → stories (vertical slices: one source to one usable mart) → tasks. Every story delivers verifiable value.

## API usage
- Credentials come from `.env` (`JIRA_BASE_URL`, `JIRA_EMAIL`, `JIRA_API_TOKEN`) or the company's equivalent. Never print them.
- Searches and gets (for example JQL search) are reads.
- Create, update, transition and comment are remote writes: show the exact payload and target, then confirm.
- Record the project keys, workflows and custom field IDs in `knowledge/company-context.md`.

## Status queries (examples)
- Done this week: `assignee = currentUser() AND statusCategory = Done AND resolved >= -7d`
- In flight: `assignee = currentUser() AND statusCategory = "In Progress"`
