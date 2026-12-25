---
name: ml-experimentation
description: "Frame and run machine learning experiments end to end: problem framing, label definition, feature engineering, leakage checks, baselines, model training, evaluation, explainability, experiment tracking. Use when: building a predictive model; forecasting; classification/regression/clustering; evaluating model quality; feature engineering; comparing models."
argument-hint: "Prediction target / use case"
---

# ML experimentation

## Workflow
1. **Frame.**
   - Business decision.
   - Target (label) definition and prediction time.
   - Unit of prediction.
   - Success metric (business + ML) and the cost of errors (FP vs FN).
   - Is ML even needed? Compare against a heuristic.
2. **Data.**
   - Build a point-in-time correct training set: features use only data available **before** the prediction time.
   - Document the label window.
   - Check class balance and data volume.
3. **Split.** Use a time-based split for temporal problems and group splits to avoid entity leakage. Keep an untouched holdout.
4. **Baseline first:** a heuristic or simple model (logistic/linear, or the naive forecast for time series).
5. **Iterate:** gradient boosting (LightGBM/XGBoost/CatBoost) for tabular data. Engineer features and tune with CV. Track everything (MLflow): params, metrics, data version, code commit.
6. **Evaluate:**
   - the right metric (PR-AUC for imbalance, MAPE/sMAPE/WAPE for forecasts, calibration if probabilities are used)
   - slice metrics across key segments and fairness checks
   - error analysis
7. **Explain:** feature importance or SHAP, and sanity-check that the top features make domain sense (leakage alarm otherwise).
8. **Document** in `templates/model-card.md` and `templates/experiment-log.md`. Hand off to `ml-deployment-monitoring`.

## Leakage checklist
- [ ] No features computed after the prediction time.
- [ ] No target-derived features or IDs that encode the label.
- [ ] Preprocessing (scaling, encoding, imputation) fitted on train only (use pipelines).
- [ ] No duplicate entities across train and test.

## Reproducibility
Set seeds, pin the environment, version the data snapshot or query, and log the git commit. A notebook is for exploration only; move training into a script or pipeline.
