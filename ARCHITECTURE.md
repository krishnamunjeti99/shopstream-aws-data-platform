# ShopStream — Architecture

> Living system-design document. It grows as the platform is built, phase by phase. By the
> capstone it should let a reader (or interviewer) understand the whole system, the trade-offs,
> and the cost story without reading any code.

---

## 1. Overview

ShopStream is an end-to-end analytics platform for a fictional online retailer. It ingests
operational and behavioural data, organizes it in an S3 lakehouse, transforms it through a
medallion architecture, loads a Redshift warehouse, and serves analytics to dashboards.

**Goals**
- Practice the full AWS data-engineering lifecycle hands-on.
- Cover batch *and* streaming ingestion, lake *and* warehouse storage, query *and* BI serving.
- Stay cost-controlled (serverless-first, tear-down discipline).

**Non-goals**
- Production-grade scale/HA (this is a learning platform).

---

## 2. Data sources

| Source | Type | Lands as | Notes |
|--------|------|----------|-------|
| Operational DB (customers, products, orders, order_items, payments) | relational / OLTP | CDC via DMS → Bronze | RDS Postgres, seeded by generator |
| Clickstream (page_view, add_to_cart, checkout, purchase) | streaming events | Kinesis → Firehose → Bronze | JSON, real-time |
| Batch feeds (inventory snapshots, reference data) | batch files | dropped to Bronze | daily |

---

## 3. Architecture diagram

```
(see README.md — keep the canonical diagram here once finalized)
```

---

## 4. Component walkthrough

> Fill in each as you build it: what it is, why it's here, the key config decisions.

- **Storage / lake (S3 + Iceberg):** _TBD (Phase 1)_
- **Operational source + serving store (RDS, DynamoDB, DMS):** _TBD (Phase 2)_
- **Catalog & query (Glue Catalog, Athena, Lake Formation):** _TBD (Phase 3)_
- **Processing (Glue Spark, Lambda, EMR Serverless):** _TBD (Phase 4)_
- **Streaming (Kinesis, Firehose, Flink):** _TBD (Phase 5)_
- **Warehouse (Redshift):** _TBD (Phase 6)_
- **Orchestration (Step Functions / Airflow, EventBridge):** _TBD (Phase 7)_
- **BI & search (QuickSight, OpenSearch, DataZone):** _TBD (Phase 8)_
- **IaC / CI-CD / containers:** _TBD (Phase 9)_
- **Security, governance & cost:** _TBD (Phase 10)_

---

## 5. Data flow (end to end)

_Describe the journey of one order and one clickstream event from source to dashboard. Fill in as
the pipeline connects up._

---

## 6. Storage & medallion design

- **Bronze:** raw, immutable, as-ingested.
- **Silver:** cleaned, typed, deduplicated, partitioned (Iceberg/Parquet).
- **Gold:** business-level marts / aggregates feeding the warehouse and BI.

_Partitioning strategy, file formats, lifecycle rules: TBD._

---

## 7. Security & governance

- **Identity:** least-privilege IAM roles per component (no long-lived keys in code).
- **Encryption:** KMS at rest, TLS in transit. _Details TBD (Phase 10)._
- **Access control:** Lake Formation fine-grained permissions; PII handling. _TBD._

---

## 8. Cost

Serverless-first by design. Pricey services (Redshift, EMR, OpenSearch, MWAA) are spun up per lab
and torn down the same day. Running cost target: **~$0 at rest**.

_Cost breakdown and optimization notes: TBD (Phase 10)._

---

## 9. Conventions

- **Region:** `ap-south-1` (Mumbai).
- **Tags:** every resource tagged `project=shopstream`, `env=dev`.
- **Naming:** `shopstream-<component>-<tier>-<suffix>`.

---

## 10. Trade-offs & decisions log

_Record notable choices and why (e.g. "Step Functions over MWAA to avoid always-on cost"). This
section is gold in interviews — it shows you reason, not just build._

---

## 11. Future work

_Things you'd add with more time/budget._
