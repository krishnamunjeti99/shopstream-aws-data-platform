# How this project grows

This is **one** project. You keep this single folder for the entire AWS course and add
content to it module by module — you never create a new skeleton. Each module's Task tells
you what to build and which folder it goes in. Here's the map:

| Folder            | What you add here                                   | When (Phase / Module)        |
|-------------------|-----------------------------------------------------|------------------------------|
| root + `docs/`    | repo, README, budget, identity setup                | Phase 0 · Modules 01–07      |
| `ingestion/`      | data generator, DMS/CDC config                      | Phase 1–2                    |
| `infra/`          | Terraform for S3, Glue, Redshift, etc.              | Phase 1, 3, 6, 9             |
| `warehouse/`      | Athena queries, then Redshift DDL + loads           | Phase 3, 6                   |
| `processing/`     | Glue Spark jobs, Lambda, EMR jobs                   | Phase 4                      |
| `streaming/`      | Kinesis producer, Firehose, Flink                   | Phase 5                      |
| `orchestration/`  | Step Functions / Airflow DAGs                       | Phase 7                      |
| `dashboards/`     | QuickSight, OpenSearch, FastAPI serving app         | Phase 8–9                    |
| `governance/`     | security, cost, Lake Formation notes                | Phase 10                     |
| `.github/workflows/` | CI pipeline (lint, test, secret-scan, deploy)    | Phase 9                      |
| `tests/`          | tests for whatever you build                        | ongoing                      |

**The loop, every module:** learn the AWS concept → do the practical in your account →
build the piece into the right folder here → commit (and tag at phase milestones).

You do NOT need Faker/pandas/Spark installed yet — add dependencies to `requirements.txt`
only when a module needs them.
