---
name: ml-deployment-monitoring
description: "Productionise and operate ML models (MLOps): packaging, model registry, batch scoring in the warehouse, real-time serving, CI/CD for models, monitoring drift and performance, retraining. Also covers LLM/GenAI features (RAG, evaluation, guardrails). Use when: deploying a model; setting up scoring pipelines; model performance dropped; drift alerts; building an LLM-powered data feature."
argument-hint: "Model name / serving pattern"
---

# ML deployment and monitoring

## Choose the serving pattern
| Need | Pattern |
|---|---|
| Daily/hourly predictions consumed by BI or ops | Batch scoring in an orchestrated job (warehouse ML, Snowpark, Spark, Python job) |
| Low-latency per request | Real-time endpoint (SageMaker, Vertex, Azure ML, Databricks Serving, FastAPI container) |
| Features shared across models | Feature store with point-in-time joins |

## Workflow
1. **Package:** a model plus preprocessing pipeline as one artifact, registered in the model registry with version, metrics, data snapshot and commit.
2. **Shared feature code** between training and inference (no training/serving skew).
3. **CI/CD:** tests (unit, schema, a minimum metric gate vs the current champion), then deploy to staging, then a shadow or canary run, then promotion via the reviewed pipeline. Never push directly to prod.
4. **Monitoring:**
   - input data quality and drift (PSI/KS per feature)
   - prediction distribution
   - performance once labels arrive
   - latency and errors
   - cost
   Alerts must have owners.
5. **Retraining policy:** schedule- or trigger-based, with champion/challenger comparison and rollback to the previous version.
6. **Document:** update the model card, write a runbook, and record the decision in an ADR.

## LLM/GenAI features
- Use only company-approved model endpoints. Never send confidential data or PII to unapproved APIs.
- Retrieval (RAG): document access controls must carry through to retrieval.
- Build an evaluation set (questions + expected answers) **before** iterating on prompts. Track quality, latency and cost per version.
- Guardrails: input/output filtering, citation of sources, refusal on out-of-scope questions, and logging without PII.
