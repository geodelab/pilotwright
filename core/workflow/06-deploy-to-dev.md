# Stage 6: Deploy to dev (optional)

**Goal:** deploy the pilot to the owner's dev account, safely and reversibly.

This is the only stage that changes AWS. All of the following must be true, in this order. If any fails, stop.

## Preconditions
1. `deploy.mode` in `pilot.config.yaml` is `deploy-to-dev`.
2. `scripts/guard-deploy.sh` exits 0. It checks that the current AWS identity's account is in `aws.allowed_account_ids`, the region matches the config, the environment is `dev`, and `pilot.expires_on` is set.
3. Every resource carries the tags `Pilot` and `ExpiresOn` (check the plan).

## Plan
1. `terraform plan -var-file=dev.tfvars -out=tfplan`
2. Write `pilot/06-deploy/plan-summary.md`: resources to add, change and destroy (counts and list), the target account ID and region, estimated cost per day, and anything destroyed or replaced (should be nothing on a first deploy).

## Gate G4
Show the plan summary. Ask the owner to approve **by typing the account ID**. A generic "yes" is not enough for this gate. If the plan destroys or replaces anything, call it out first.

## Apply
1. Run `scripts/guard-deploy.sh` again (credentials may have changed).
2. `terraform apply tfplan` (the saved plan only; never `-auto-approve` without a saved plan).
3. Log the start time, end time, outputs and any errors in `deploy-log.md`. If apply fails, stop, show the error and propose a fix. Do not retry blindly.
4. Load the synthetic data into the landing zone.

## Never
- Deploy to an account outside the allowlist, or to `stage` or `prod`.
- Run `terraform destroy`, `state rm`, `import` or `force-unlock` without separate, explicit approval.
- Change resources outside Terraform (console or CLI writes). Read-only AWS CLI calls are fine.
- Store state in the repository. Use local state ignored by git, or the backend in the config.

## Teardown
Write `teardown.md`: the `terraform destroy -var-file=dev.tfvars` command, what to check afterwards (buckets emptied, no tagged resources left), and the `ExpiresOn` date. Run it only when the owner asks.
