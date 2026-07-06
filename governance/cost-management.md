# ShopStream — Cost Management

> Template to fill in with YOUR setup. Replace every `_(fill in)_` and complete the `TODO`s from
> what you configured and what you learned in Module 02. Delete this note when done.

---

## 1. Free Tier status

- **Account created:** _(fill in date — check Account settings)_
- **Free Tier model:** _(fill in: "new credit-based Free plan" if created after 2025-07-15, else "legacy 12-month")_
- **Deadline / clock:** _(fill in — if new model, the 6-month/credit expiry date; if legacy, the 12-month trial end)_
- **Consequence for this project:** _(fill in — e.g. "schedule Redshift/EMR phases before <date> while credits/trials cover them")_

## 2. Guard rails in place

- **Budget(s):** _(fill in — e.g. "$5/month cost budget, alerts at 80% + 100% to <email>"; note the $1 tripwire too if you kept it)_
- **Cost Anomaly Detection:** _(fill in — "AWS-services monitor with email subscription", yes/no)_
- **Where I check spend:** Cost Explorer, grouped by Service (weekly).

## 3. Tagging for cost allocation

- **Convention:** every resource tagged `project=shopstream` and `env=dev`.
- **Activated as cost allocation tags:** _(fill in: yes/no — Billing → Cost allocation tags. Note: user tags only appear here once a resource uses them, so revisit after Phase 1.)_
- **Why:** lets Cost Explorer isolate ShopStream's spend from anything else in the account.

## 4. Cost drivers for ShopStream

For each component: what meter bills it, whether it's safe to leave running, and the cheapest way
to use it. **One row is filled as an example — complete the rest from the Module 02 theory.**

| Component | Billing meter | Leave running? | Cheapest option |
|-----------|---------------|----------------|-----------------|
| S3 (lake) | GB stored + requests + transfer out | ✅ safe (cheap at rest) | lifecycle rules; keep data in `ap-south-1` |
| Glue (ETL) | _(fill in)_ | _(fill in)_ | _(fill in)_ |
| Athena | _(fill in)_ | _(fill in)_ | _(fill in)_ |
| Kinesis | _(fill in)_ | _(fill in)_ | _(fill in)_ |
| Redshift | _(fill in)_ | _(fill in)_ | _(fill in)_ |
| EMR | _(fill in)_ | _(fill in)_ | _(fill in)_ |
| OpenSearch | _(fill in)_ | _(fill in)_ | _(fill in)_ |
| Orchestration (MWAA / Airflow) | _(fill in)_ | _(fill in)_ | _(fill in)_ |

## 5. Cost-control policy

The rules I follow for the whole course. _(Write 3–5. One example given — add the rest.)_

1. One region only (`ap-south-1`); never create resources elsewhere by accident.
2. _(fill in — e.g. tear-down habit)_
3. _(fill in)_
4. _(fill in)_
5. _(fill in)_

---

_Acceptance check: could a stranger read this and understand exactly how ShopStream stays near $0?_
