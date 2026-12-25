---
description: "Jupyter notebook hygiene for analysis and data science."
applyTo: "**/*.ipynb"
---

# Notebooks

- Notebooks are for **exploration and communication**, not production. Move reusable logic into `.py` modules and import it.
- First cell: purpose, author, date, data sources, and the question being answered. Last cell: conclusions and next steps.
- The notebook must run top-to-bottom on a fresh kernel. No hidden state and no out-of-order cells.
- Load credentials from the environment. Never paste secrets into cells.
- Strip outputs before commit (`nbstripout` pre-commit hook). Never commit outputs containing raw data or PII.
- Query with `LIMIT` or sampling during exploration, and state when results are from a sample.
- Label every chart: title, axis labels with units, source, and date range.
- Set random seeds for anything stochastic.
