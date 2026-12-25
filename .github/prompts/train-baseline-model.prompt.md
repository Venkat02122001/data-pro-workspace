---
description: "Frame an ML problem and build a leakage-free baseline with tracked experiments."
---

Use the `ml-experimentation` skill.

Use case: ${input:usecase:what to predict and for which decision}

1. Framing: the label, prediction time, unit, metrics and cost of errors. Is ML needed?
2. Dataset: a point-in-time correct query (read-only) and the split strategy.
3. Baseline: a heuristic plus a simple model. Then one stronger model (gradient boosting).
4. Evaluate: the main metric, slices, calibration, and error analysis. Run the leakage checklist.
5. Output: results table, recommendation, `templates/model-card.md` draft, and `templates/experiment-log.md` entry.
Code goes in scripts or a package (notebooks only for exploration). Seeds are set and the environment is pinned.
