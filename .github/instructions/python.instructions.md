---
description: "Python standards for data pipelines, analysis and ML code."
applyTo: "**/*.py"
---

# Python standards

- Python ≥ 3.11. One virtual env per project (`uv`, `venv` or `poetry`). Pin dependencies in a lock file.
- Lint and format with `ruff` (config in `pyproject.toml`). Add type hints on all public functions and check them with `mypy` or `pyright` where the project uses them.
- Structure: `src/<package>/`, `tests/`, `pyproject.toml`. No logic at import time. Put entry points behind `if __name__ == "__main__":` or a CLI (`typer`/`click`).
- Configuration via environment variables or config files (`pydantic-settings`). Never hard-code credentials, hosts or environment names.
- Logging: use the `logging` module with structured context (run_id, table, row counts), not `print`. Never log secrets or PII.
- Make pipelines idempotent: re-running the same input produces the same output. Use explicit retries with backoff on transient errors only.
- Handle errors explicitly. Catch specific exceptions and never swallow them silently (`except Exception: pass` is forbidden).
- Data handling:
  - Prefer pushing compute to the warehouse (SQL) over pulling large data into pandas.
  - Use `polars` or `duckdb` for local heavy lifting, and `pandas` for small or interop work.
  - Validate schemas at boundaries (`pandera`, `pydantic`, or data contracts).
  - Never write data files into the repo.
- Tests: `pytest`, with small synthetic fixtures (never real customer data). Cover transformations, edge cases (nulls, empty input, duplicates, time zones) and failure paths.
- ML code: set random seeds, log parameters, metrics and artifacts (MLflow or similar), and keep training and inference feature logic shared to avoid skew.
