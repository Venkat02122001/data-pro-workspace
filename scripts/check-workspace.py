"""Validate the workspace structure, agent-file frontmatter, config syntax, and secret hygiene.

Usage: python scripts/check-workspace.py   (exit code 0 = OK, 1 = problems found)
"""

from __future__ import annotations

import json
import re
import subprocess
import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

REQUIRED = [
    "AGENTS.md",
    "CLAUDE.md",
    "README.md",
    "BOOTSTRAP_PROMPT.md",
    ".gitignore",
    ".env.example",
    ".pre-commit-config.yaml",
    ".github/copilot-instructions.md",
    ".github/pull_request_template.md",
    "config/environments.yaml",
    "config/connections.toml.example",
    "config/profiles.yml.example",
    "knowledge/company-context.md",
    "knowledge/data-landscape.md",
    "knowledge/glossary.md",
    "templates/trace.md",
    "secrets/README.md",
    "traces/README.md",
    "projects/README.md",
]

MUST_BE_IGNORED = [
    ".env",
    "secrets/connections.toml",
    "secrets/key.p8",
    "traces/x.md",
    "scratch/x.py",
    "data.csv",
]

SECRET_PATTERNS = [
    re.compile(r"-----BEGIN [A-Z ]*PRIVATE KEY-----"),
    re.compile(r"AKIA[0-9A-Z]{16}"),
    re.compile(r"gh[pousr]_[A-Za-z0-9]{36,}"),
    re.compile(r"xox[abpr]-[A-Za-z0-9-]{10,}"),
    re.compile(r"(?i)(password|secret|token|api_key)[ \t]*[=:][ \t]*['\"]?[A-Za-z0-9/+_\-]{16,}"),
]

SKIP_DIRS = {".git", ".venv", "projects", "secrets", "traces", "scratch", "node_modules"}

errors: list[str] = []


def frontmatter(path: Path) -> dict[str, str] | None:
    text = path.read_text(encoding="utf-8")
    if not text.startswith("---"):
        return None
    end = text.find("\n---", 3)
    if end == -1:
        return None
    fields: dict[str, str] = {}
    for line in text[3:end].splitlines():
        if ":" in line and not line.startswith(" "):
            key, _, value = line.partition(":")
            fields[key.strip()] = value.strip().strip('"')
    return fields


def check_required() -> None:
    for rel in REQUIRED:
        if not (ROOT / rel).is_file():
            errors.append(f"missing required file: {rel}")


def check_skills() -> None:
    for skill in sorted((ROOT / ".github/skills").glob("*/SKILL.md")):
        fm = frontmatter(skill)
        name = skill.parent.name
        if fm is None:
            errors.append(f"{skill.relative_to(ROOT)}: missing YAML frontmatter")
            continue
        if not fm.get("description"):
            errors.append(f"{skill.relative_to(ROOT)}: missing description")
        if name != "_template" and fm.get("name") != name:
            errors.append(f"{skill.relative_to(ROOT)}: name '{fm.get('name')}' != folder '{name}'")
        if name != "_template" and f"`{name}`" not in (ROOT / "AGENTS.md").read_text(encoding="utf-8"):
            errors.append(f"skill '{name}' not listed in AGENTS.md skills table")


def check_frontmatter(pattern: str, required_key: str) -> None:
    for f in sorted((ROOT / ".github").glob(pattern)):
        fm = frontmatter(f)
        if fm is None or not fm.get(required_key):
            errors.append(f"{f.relative_to(ROOT)}: frontmatter missing '{required_key}'")


def check_config_syntax() -> None:
    try:
        import yaml  # type: ignore[import-untyped]
    except ImportError:
        yaml = None
        print("note: pyyaml not installed; skipping YAML parse checks")
    for f in ROOT.rglob("*"):
        if any(part in SKIP_DIRS for part in f.relative_to(ROOT).parts) or not f.is_file():
            continue
        try:
            if f.suffix == ".json":
                json.loads(f.read_text(encoding="utf-8"))
            elif f.suffix == ".toml" or f.name.endswith(".toml.example"):
                tomllib.loads(f.read_text(encoding="utf-8"))
            elif yaml and f.suffix in {".yml", ".yaml"}:
                list(yaml.safe_load_all(f.read_text(encoding="utf-8")))
        except Exception as exc:
            errors.append(f"{f.relative_to(ROOT)}: parse error: {exc}")


def check_secrets() -> None:
    for f in ROOT.rglob("*"):
        rel = f.relative_to(ROOT)
        if any(part in SKIP_DIRS for part in rel.parts) or not f.is_file() or f.name == ".env":
            continue
        if f.suffix in {".png", ".jpg", ".pdf"} or f.name == "check-workspace.py":
            continue
        text = f.read_text(encoding="utf-8", errors="ignore")
        for pat in SECRET_PATTERNS:
            if pat.search(text):
                errors.append(f"{rel}: possible secret matching /{pat.pattern[:30]}.../")


def check_gitignore() -> None:
    if not (ROOT / ".git").exists():
        print("note: not a git repo yet; skipping git check-ignore (run bootstrap)")
        return
    for rel in MUST_BE_IGNORED:
        result = subprocess.run(["git", "check-ignore", "-q", "--no-index", rel], cwd=ROOT, check=False)
        if result.returncode != 0:
            errors.append(f".gitignore does not ignore: {rel}")


def main() -> int:
    check_required()
    check_skills()
    check_frontmatter("agents/*.agent.md", "description")
    check_frontmatter("prompts/*.prompt.md", "description")
    check_frontmatter("instructions/*.instructions.md", "applyTo")
    check_config_syntax()
    check_secrets()
    check_gitignore()
    skills = len(list((ROOT / ".github/skills").glob("*/SKILL.md"))) - 1
    agents = len(list((ROOT / ".github/agents").glob("*.agent.md")))
    prompts = len(list((ROOT / ".github/prompts").glob("*.prompt.md")))
    rules = len(list((ROOT / ".github/instructions").glob("*.instructions.md")))
    print(f"skills={skills} agents={agents} prompts={prompts} instruction_files={rules}")
    if errors:
        print(f"FAILED ({len(errors)} problem(s)):")
        for e in errors:
            print(f"  - {e}")
        return 1
    print("OK: workspace is valid")
    return 0


if __name__ == "__main__":
    sys.exit(main())
