# Naming standards for data artifacts on AWS

Defaults the agent uses for every resource and catalog object it names. To use your organization's own convention, write it in `core/standards/house-rules.md`; house rules always win over this file.

Basis: AWS service naming rules and conventions that held up on real data-platform projects. Service limits below are the ones documented by AWS at the time of writing. The agent must check current limits in AWS documentation before relying on one.

---

## 1. Principles

1. Lowercase only. Hyphens in AWS resource names, underscores in catalog objects (Glue, Athena, Redshift, Iceberg).
2. No PII, customer data, secrets, or account IDs in any name.
3. Same name in the resource and in its `Name` tag.
4. Short project token. The prefix repeats on every resource and eats length limits.
5. Stable. Renaming a VPC or bucket means recreating it. Do not rename for style.
6. Terraform sets every name from `local.name_prefix`; never hand-type a name in the console.

## 2. The token model

```
<project>-<env>-<type>-<purpose>
```

| Token | Rule | Example |
|---|---|---|
| `project` | 3 to 12 chars, `[a-z0-9]`, identical to the `Project` tag | `acme` |
| `env` | `dev`, `stage` or `prod`. Pilots are always `dev` | `dev` |
| `type` | short resource-type token from section 3 | `s3`, `gluejob` |
| `purpose` | what it is or does, hyphen-separated | `bronze`, `silver-load` |

In Terraform: `name_prefix = "${var.project}-${var.environment}"`, then `"${local.name_prefix}-<type>-<purpose>"`.

## 3. Resource types

| Resource | Pattern | Example | Limit to respect |
|---|---|---|---|
| S3 bucket (one per zone) | `<project>-<env>-s3-<zone>` | `acme-dev-s3-bronze` | 3-63 chars, lowercase, no dots; globally unique |
| S3 bucket (other) | `<project>-<env>-s3-<purpose>` | `acme-dev-s3-athena-results` | same |
| KMS key alias | `alias/<project>-<env>-kms-<purpose>` | `alias/acme-dev-kms-datalake` | |
| IAM role | `<project>-<env>-role-<purpose>` | `acme-dev-role-glue-silver` | 64 chars |
| IAM policy | `<project>-<env>-policy-<purpose>` | `acme-dev-policy-glue-silver` | 128 chars |
| Glue job | `<project>-<env>-gluejob-<zone>-<action>` | `acme-dev-gluejob-silver-load` | 255 |
| Glue crawler | `<project>-<env>-gluecrawler-<purpose>` | `acme-dev-gluecrawler-landing` | |
| Lambda | `<project>-<env>-lambda-<purpose>` | `acme-dev-lambda-pipeline-state` | 64 |
| Step Functions | `<project>-<env>-sfn-<purpose>` | `acme-dev-sfn-lake-refresh` | 80 |
| EventBridge rule | `<project>-<env>-evb-<purpose>` | `acme-dev-evb-refresh-15min` | 64 |
| DMS replication instance | `<project>-<env>-dms-ri[-<variant>]` | `acme-dev-dms-ri` | 63; start with a letter; no trailing or double hyphens |
| DMS endpoint | `<project>-<env>-dms-src-<source>` / `-tgt-<zone>` | `acme-dev-dms-src-crm` | 63 |
| DMS task | `<project>-<env>-dms-task-<source>-<mode>` | `acme-dev-dms-task-crm-fullload` | 255 |
| DynamoDB table | `<project>-<env>-ddb-<purpose>` | `acme-dev-ddb-pipeline-config` | 3-255 |
| SNS topic / SQS queue | `<project>-<env>-sns-<purpose>` / `-sqs-<purpose>` | `acme-dev-sns-pipeline-alerts` | SQS 80 |
| Secrets Manager | `<project>/<env>/<purpose>` | `acme/dev/crm-db-readonly` | 512; path style allowed |
| CloudWatch log group (custom) | `/<project>/<env>/<component>` | `/acme/dev/pipeline-state` | 512 |
| CloudWatch alarm | `<project>-<env>-alarm-<purpose>` | `acme-dev-alarm-freshness-silver` | |
| VPC / subnet / SG | `<project>-<env>-vpc`, `-subnet-<tier>-<az>`, `-sg-<purpose>` | `acme-dev-sg-dms` | |
| VPC endpoint | `<project>-<env>-vpce-<service>` | `acme-dev-vpce-secretsmanager` | |
| RDS / Aurora | `<project>-<env>-rds-<purpose>` | `acme-dev-rds-metadata` | 63, lowercase, starts with a letter |
| Redshift Serverless namespace / workgroup | `<project>-<env>-rs-ns` / `-rs-wg` | `acme-dev-rs-wg` | 3-64, lowercase |
| Athena workgroup | `<project>-<env>-athena-<purpose>` | `acme-dev-athena-analysts` | |
| Lake Formation tag / permission set | `<project>-<env>-lf-<purpose>` | | |
| SageMaker / Bedrock artifacts | `<project>-<env>-sm-<purpose>` / `-bedrock-<purpose>` | `acme-dev-bedrock-kb-contracts` | Bedrock agent names: letters, digits, `-`, `_` (verify length) |
| Quick (BI) dataset | `<project>_<env>_<product>` | `acme_dev_revenue` | verify current limit |

## 4. Tags

Every resource gets these tags through the provider's `default_tags`, plus `Name` on each resource:

| Key | Value |
|---|---|
| `Name` | the resource name above |
| `Project` | the `project` token |
| `Environment` | `dev` for pilots |
| `Owner` | the owner's email or team, from the config |
| `ManagedBy` | `terraform` |
| `Pilot` | the pilot name, so everything from one pilot can be found and removed |
| `ExpiresOn` | a date (`YYYY-MM-DD`) after which the pilot should be torn down |

Optional: `Zone` (landing, bronze, silver, gold), `DataClass` (`synthetic`, `sample`, `customer`). If your organization mandates other tag keys or values, put them in `house-rules.md`.

## 5. Data lake layout

One bucket per zone (clean access control, lifecycle, blast radius, cost attribution, per-zone encryption). Zone names depend on the requirement; defaults:

| Zone | Bucket | Format | Writer |
|---|---|---|---|
| landing | `<p>-<e>-s3-landing` | raw files as received | ingestion only |
| bronze | `<p>-<e>-s3-bronze` | Parquet, faithful to source, immutable | ingestion only |
| silver | `<p>-<e>-s3-silver` | Apache Iceberg (or S3 Tables) | silver jobs only |
| gold | `<p>-<e>-s3-gold` | Apache Iceberg (or S3 Tables) | gold jobs only |
| athena results | `<p>-<e>-s3-athena-results` | query output, short lifecycle | Athena |

Prefix layout (decision D5 for the date style):

```
s3://<bucket>/<source>/<schema>/<table>/<year>/<month>/<day>/part-*.parquet
```

## 6. Catalog objects

| Object | Rule | Example |
|---|---|---|
| Glue database | `<project>_<env>_<zone>` | `acme_dev_silver` |
| Table | `snake_case`, singular entity noun, no zone prefix (the database is the zone) | `customer`, `order_line` |
| Gold dimension / fact | `dim_<entity>`, `fact_<process>` | `dim_customer`, `fact_order_line` |
| Reference table | `ref_<name>` | `ref_country` |
| Staging table | `stg_<source>_<table>` | `stg_crm_account` |
| View | `v_<purpose>` | `v_active_customer` |
| Column | `snake_case`, no reserved words | `order_total_amount` |
| Key | natural `<entity>_id`, surrogate `<entity>_sk` | `customer_id`, `customer_sk` |
| Boolean | `is_` / `has_` prefix | `is_active` |
| Timestamp / date | `_ts` (UTC) / `_date` suffix | `created_ts`, `order_date` |
| Amount | include unit or currency in name or comment | `total_amount_usd` |

## 7. Technical (lineage) columns

Every silver and gold row carries:

| Column | Meaning |
|---|---|
| `_source_system`, `_source_table`, `_source_pk` | lineage back to the source |
| `_ingested_at`, `_updated_at` | load times (UTC) |
| `_run_id` | ties the row to one pipeline run |
| `_is_deleted`, `_deleted_at` | soft delete; never hard delete outside a reviewed purge |

Athena DDL needs backticks around names that start with an underscore. This is decision D2.

## 8. Pipeline metadata

Config and run-log tables are named `<project>-<env>-ddb-pipeline-config` and `<project>-<env>-ddb-pipeline-run-log`. Run IDs are `run_id` (UUID). Log lines carry `run_id`, `table_id`, `job`, `env`.

## 9. Defaults that teams often change

| # | Default here | Change it in `house-rules.md` if |
|---|---|---|
| 1 | The `s3` type token stays in bucket names (`acme-dev-s3-bronze`) | your convention omits it |
| 2 | Technical columns start with `_` (Athena DDL needs backticks for these) | you prefer a `meta_` prefix |
| 3 | No account ID or random suffix in bucket names, unless the name is taken | you always suffix |
| 4 | Date prefixes are Hive style (`ingest_date=YYYYMMDD`) when the engine uses partition projection, otherwise `year/month/day` | you have a fixed layout |
| 5 | Zones are bronze/silver/gold; the agent may propose others when the requirement needs them | you use raw/curated/serving |
| 6 | No region in names | you run multi-region pilots |
| 7 | When the customer already has a convention, follow theirs and record it in an ADR | never: this one should stay |

## 10. Review checklist for names

- [ ] Matches `<project>-<env>-<type>-<purpose>` or a documented exception
- [ ] Within the service length limit
- [ ] `env` is `dev`, `stage` or `prod`
- [ ] Catalog objects use underscores, resources use hyphens
- [ ] No PII, account ID or secret
- [ ] `Name` tag equals the resource name
