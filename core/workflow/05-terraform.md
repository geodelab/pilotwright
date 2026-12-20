# Stage 5: Terraform

**Goal:** Terraform that implements the approved design and validates locally.

## Write
1. `pilot/05-terraform/` with `versions.tf`, `providers.tf`, `variables.tf`, `locals.tf`, `main.tf` (or one file per layer), `outputs.tf`, `dev.tfvars` and `README.md`.
2. Follow `terraform-rules.md` and any house rules: pinned versions, tags via `default_tags`, names from `local.name_prefix`, no secrets.
3. Build in readable layers: network and security, storage zones, catalog, ingestion, transformation, serving, observability.
4. Add `pilot/05-terraform/data/` with a **synthetic data generator** (Python or SQL) that produces realistic data matching the requirements: right columns, plausible distributions, a few deliberate edge cases (nulls, duplicates, late records) so the pilot shows how it handles them. Use real data only if the config says `data.mode: customer-approved`.
5. Write the tests you will run in stage 7 into `pilot/07-evidence/test-plan.md` now, while the design is fresh: one test per requirement the customer cares about, with the expected result.

## Validate (read-only, always allowed)
`terraform fmt -check`, `terraform init`, `terraform validate`. Run `tflint` and `checkov` if installed. Record results in the README.

## Next
If `deploy.mode` is `deploy-to-dev`, go to stage 6. If `plan-only`, run `terraform plan` (read-only) if credentials allow, summarize it, and go to stage 8.
