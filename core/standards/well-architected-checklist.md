# Well-Architected checklist for a data pilot

Run this at the end of the architecture stage and again before handoff. Mark each item pass, fail or not applicable, and give a reason for every fail. If your agent has a Well-Architected review tool or skill, use it as well.

## Operational excellence
- [ ] Everything defined as code, deployed by the pipeline
- [ ] Structured JSON logs with `run_id`; one story per run
- [ ] Runbook covers: pipeline failed, rerun a table, backfill, rebuild a table, stuck lock
- [ ] All resources tagged (five mandatory tags)

## Security
- [ ] One least-privilege role per job group, ARN-scoped
- [ ] KMS key for S3, DynamoDB, logs, Glue; TLS only; buckets block public access
- [ ] No secrets in code; Secrets Manager for credentials
- [ ] Access model decided once: Lake Formation or IAM-only, not mixed without an ADR
- [ ] Data classification stated; synthetic data unless the owner approved real data for a dev account

## Reliability
- [ ] Idempotent loads; watermark after commit
- [ ] Failure isolated per table; alert carries execution id
- [ ] Schema drift behaviour defined (fail loudly, never drop silently)
- [ ] Late or out-of-order data handled (order by commit time, look-back)
- [ ] Rollback path (Iceberg time travel) documented

## Performance efficiency
- [ ] Partition pruning by date/watermark; no full-prefix scans
- [ ] File sizes planned (about 128 MB target); compaction scheduled
- [ ] Hidden partitions on Iceberg; none on small tables
- [ ] Workers right-sized from metrics, not guesses

## Cost optimization
- [ ] Empty cycles skipped before compute starts
- [ ] Lifecycle rules on landing, bronze and query-result buckets
- [ ] Serverless or on-demand where load is spiky
- [ ] Budget and alarm set; cost estimate attached

## Sustainability
- [ ] Incremental loads, compaction, compression (zstd), no always-on resources

## Data quality
- [ ] Key not null, key unique after dedupe, non-zero rows when files exist, fact-to-dimension referential check, freshness
- [ ] Checks run before the target write; failure keeps the watermark
