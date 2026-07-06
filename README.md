# ShopStream — AWS Data Platform

An end-to-end analytics platform for a fictional online store, built on AWS to practice
the full data-engineering lifecycle: ingestion (batch + streaming) → an S3/Iceberg lakehouse →
transformation → a Redshift warehouse → BI & search — orchestrated, governed, cost-controlled,
and deployed from code.

> **Status:** 🚧 in progress — built module by module as a hands-on learning project.
> Each phase adds a real component. See [`ARCHITECTURE.md`](./ARCHITECTURE.md) for the design.

---

## Architecture

```
 SOURCES                INGEST                 LAKE (S3 + Iceberg)        WAREHOUSE        SERVE
 ┌─────────────┐   ┌──────────────────┐   ┌──────────────────────┐   ┌────────────┐   ┌──────────┐
 │ RDS Postgres│──►│ DMS (CDC)        │──►│ Bronze → Silver →Gold│──►│ Redshift   │──►│QuickSight│
 │ (orders)    │   │ Glue ETL (Spark) │   │ Glue Catalog         │   │ (star      │   │OpenSearch│
 │ clickstream │──►│ Kinesis→Firehose │──►│ Athena (query)       │   │  schema)   │   │FastAPI   │
 │ batch files │──►│ Lambda (events)  │   │ Lake Formation (gov) │   │ Spectrum   │   │  dashbd  │
 └─────────────┘   └──────────────────┘   └──────────────────────┘   └────────────┘   └──────────┘
                          ▲                                                                  ▲
        ORCHESTRATION:   Step Functions / Airflow + EventBridge ───────────────────────────┘
        CROSS-CUTTING:   IAM · KMS · DataZone · CloudWatch · Cost Explorer · Terraform · GitHub Actions
```

## What this demonstrates

- **Storage & lakehouse:** S3 medallion (Bronze/Silver/Gold) with Apache Iceberg tables.
- **Ingestion:** CDC from a relational source (DMS), real-time clickstream (Kinesis/Firehose),
  batch file feeds.
- **Processing:** serverless Spark (AWS Glue), event-driven Lambda, EMR Serverless.
- **Catalog & query:** Glue Data Catalog, Athena (serverless SQL), Lake Formation governance.
- **Warehouse:** Redshift Serverless star schema with distribution/sort-key design and Spectrum.
- **Orchestration:** Step Functions / Airflow DAGs scheduled via EventBridge.
- **Serving:** QuickSight dashboards, OpenSearch search/alerting, a FastAPI API on Fargate.
- **Engineering practice:** Infrastructure as Code (Terraform), CI/CD (GitHub Actions),
  encryption/governance, and cost optimization.

## Repository structure

| Path | Contents |
|------|----------|
| `infra/` | Terraform/CDK — all AWS resources as code |
| `ingestion/` | data generators, DMS config, Kinesis producers |
| `processing/` | Glue/EMR Spark jobs, Lambda functions |
| `streaming/` | Kinesis/Firehose/Flink configs & code |
| `warehouse/` | Redshift DDL, load scripts, dbt models |
| `orchestration/` | Step Functions / Airflow DAGs |
| `dashboards/` | QuickSight definitions, FastAPI serving app |
| `governance/` | Lake Formation, KMS, security & cost docs |
| `docs/` | per-phase write-ups and design notes |

## Tech stack

Python · PySpark · SQL · AWS (S3, Glue, Athena, Redshift, Kinesis, Lambda, Step Functions,
DMS, QuickSight, OpenSearch, Lake Formation, DataZone) · Apache Iceberg · Terraform · GitHub Actions

## Getting started

> Setup and per-phase build steps live in [`docs/`](./docs). Region: `ap-south-1`.
> All resources are tagged `project=shopstream`, `env=dev`. Cost-controlled by design — see the
> cost notes in `governance/`.

## License

MIT
