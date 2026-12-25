---
description: "Branching, commits, signing, PRs and release workflow."
applyTo: "**"
---

# Git workflow

## Before work

1. Read the repo's own `README`, `CONTRIBUTING` and `AGENTS.md` (if present). Repo rules override generic ones, but never override the safety rules.
2. `git fetch` and check the current branch and status before any change.
3. Create a branch from the correct base (`main`, or `develop` in gitflow repos): `<type>/<ticket>-<short-desc>`, for example `feat/DATA-123-orders-incremental`.

## Commits

- Conventional Commits: `type(scope): summary` (≤ 72 chars), then a body explaining **why**. Add a ticket reference if one exists.
- Keep commits small and logical. Never mix formatting changes with logic changes.
- **Signed commits are mandatory.** Set up SSH or GPG signing once (`git config commit.gpgsign true`, `gpg.format ssh`, `user.signingkey`).
- Never use `--no-gpg-sign`, `--no-verify`, or squash-merges intended to dodge signing rules.
- Verify before pushing: `git log --format='%h %G? %s' origin/<base>..HEAD`. Every commit must show `G`.

## Pull requests

- Use `.github/pull_request_template.md`: what, why, how it was tested, data impact, rollback.
- Include evidence: test output, row counts before/after, query results on dev.
- Link the ticket. Request review from the code owners.
- `git push`, PR creation and merges are remote writes, so the two-step confirmation applies.

## Never

- Commit directly to protected branches.
- Force-push shared branches or rewrite published history.
- Commit data files, secrets, notebook outputs containing data, or large binaries.
