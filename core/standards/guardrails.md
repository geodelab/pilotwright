# Guardrails

**MUST** rules are never broken. **SHOULD** rules need a written reason to skip. House rules (`house-rules.md`) can add rules or make these stricter; they cannot remove a MUST about AWS changes, credentials or data.

## 1. Working with the owner
- **MUST** stop at every gate and wait for an explicit yes. Gate G4 needs the account ID typed by the owner.
- **MUST** write down every assumption and ask when something is ambiguous.
- **MUST** treat the inputs as the source of truth; flag conflicts instead of resolving them silently.
- **MUST** log every input and decision in `inputs-log.md`.
- **MUST NOT** commit, push or delete files without the owner's approval.

## 2. AWS changes
- **MUST** change AWS only in stage 6, only through `terraform apply` of a saved, reviewed plan.
- **MUST** run `scripts/guard-deploy.sh` before every apply, and stop if it fails.
- **MUST NOT** touch an account outside `aws.allowed_account_ids`, or any environment other than `dev`.
- **MUST NOT** run `destroy`, `import`, `state rm`, `force-unlock` or any console/CLI write without separate approval.
- **MUST** tag every resource with `Project`, `Environment`, `Owner`, `ManagedBy`, `Pilot`, `ExpiresOn`.
- **SHOULD** keep the pilot within the daily cost the owner set in the config; stop and ask if the plan exceeds it.

## 3. Credentials and data
- **MUST NOT** put credentials, keys, tokens or connection strings in code, config, prompts, logs or reports. Use the owner's AWS profile, IAM roles and AWS Secrets Manager.
- **MUST** use synthetic data unless `data.mode` is `customer-approved`.
- **MUST NOT** copy personal data or customer confidential values into documents or the report. IDs and aggregates only.
- **MUST** mask account IDs in the customer report by default.

## 4. Data platform design
- **MUST NOT** let anything but ingestion write to bronze/raw. Bronze is immutable and faithful to source.
- **MUST NOT** let gold/serving read bronze directly.
- **MUST** use an open table format (Apache Iceberg or Amazon S3 Tables) for curated layers unless an ADR says otherwise.
- **MUST** make loads idempotent and soft-delete instead of hard delete.

## 5. Security baseline
- **MUST** encrypt data at rest (KMS) and in transit (TLS only); block public access on every bucket.
- **MUST** use least-privilege IAM, scoped to the pilot's resources.
- **MUST** keep CloudTrail and logging on. Never disable monitoring.

## 6. Honesty
- **MUST** end every document with a validation status.
- **MUST NOT** claim anything works until it has run in AWS and the evidence is recorded.
- **MUST** label every estimate as an estimate. Measured numbers come only from stage 7.
