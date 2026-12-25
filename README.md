# Data Professional Workspace

A portable, company-agnostic workspace for end-to-end data work (engineering, analytics engineering, analysis, data science and ML) with AI agents.
Drop it on a new machine, fill in `knowledge/` and `config/`, clone repos into `projects/`, and start working.

It contains **no company data and no secrets**: only rules, skills, agent personas, prompts, templates and scripts.

## Quick start

```powershell
# Windows
./scripts/bootstrap.ps1
```

```bash
# macOS / Linux
./scripts/bootstrap.sh
```

The bootstrap script:
1. Creates `.env` from `.env.example` (if missing).
2. Creates a Python virtual env `.venv` and installs `pre-commit`, `ruff`, `sqlfluff` and `pyyaml`.
3. Runs `git init` (if needed) and installs pre-commit hooks.
4. Runs `scripts/check-workspace.py` to validate the structure.

Then:
1. Open the folder in VS Code and accept the recommended extensions.
2. Fill in `knowledge/company-context.md` (or run the `/first-week-onboarding` prompt).
3. Declare environments in `config/environments.yaml`.
4. Copy `config/*.example` into `secrets/` (without `.example`) and fill in values locally.
5. Clone repos into `projects/`.

## Folder map

```
data-pro-workspace/
├── AGENTS.md                  # MASTER rules for all AI agents (source of truth)
├── CLAUDE.md                  # pointer → AGENTS.md
├── BOOTSTRAP_PROMPT.md        # one prompt that rebuilds this whole workspace from scratch
├── .github/
│   ├── copilot-instructions.md    # pointer → AGENTS.md
│   ├── instructions/              # path-scoped rules (auto-applied by Copilot via applyTo)
│   ├── skills/                    # playbooks: <name>/SKILL.md (+ references/)
│   ├── agents/                    # role personas (*.agent.md)
│   ├── prompts/                   # reusable workflows (*.prompt.md → /name in chat)
│   └── pull_request_template.md
├── .vscode/                   # settings, recommended extensions, MCP example
├── config/                    # environment registry + connection/profile templates (no secrets)
├── secrets/                   # real connection files (gitignored)
├── knowledge/                 # company memory: context, landscape, glossary, decisions
├── templates/                 # trace, ADR, runbook, data contract, model card, reports...
├── scripts/                   # bootstrap, new-trace, check-workspace
├── projects/                  # cloned repos (each with its own git; ignored here)
├── scratch/                   # throwaway work (gitignored)
└── traces/                    # session traces (gitignored)
```

## How the AI layers fit together

| Layer | What | Loaded |
|---|---|---|
| `AGENTS.md` | Non-negotiable rules: safety, secrets, privacy, git, traces | Always |
| `.github/instructions/` | Coding standards per file type | Automatically when matching files are in context |
| `.github/skills/` | Step-by-step playbooks for a type of task | On demand, when the task matches the description |
| `.github/agents/` | Personas: data engineer, analyst, scientist, reviewer... | When selected in the agent picker |
| `.github/prompts/` | Repeatable workflows | `/prompt-name` in chat |
| `knowledge/` | Facts about the current company | Read at start; updated as you learn |

## Day-to-day

- New session: `/start-session` (creates a trace).
- New pipeline: `/new-pipeline`. New dbt model: `/new-dbt-model`.
- Explore a dataset: `/explore-dataset`. Baseline ML model: `/train-baseline-model`.
- Something broke: `/debug-pipeline-failure`.
- Review SQL: `/review-sql`, or select the **reviewer** agent.
- Reporting: `/weekly-status`, `/write-handover`.

## Maintenance

- Update hook versions: `pre-commit autoupdate`.
- Validate the workspace: `python scripts/check-workspace.py`.
- Add a skill: copy `.github/skills/_template/` and add it to the skills table in `AGENTS.md`.
