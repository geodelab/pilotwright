# Stage 0: Prerequisites

**Goal:** confirm the environment before any work, so the pilot does not fail halfway.

## Steps
1. Check `pilot.config.yaml` exists and has: `project`, `owner`, `aws.region`, `aws.profile`, `aws.allowed_account_ids`, `deploy.mode`, `data.mode`, `pilot.expires_on`.
2. Run `scripts/check-prereqs.sh` and copy its output to `pilot/00-prereqs/prereq-check.md`. The script is read-only: it checks tool versions and calls `aws sts get-caller-identity`.
3. If `deploy.mode` is `deploy-to-dev`, confirm:
   - the AWS profile resolves to an account in `aws.allowed_account_ids`
   - the owner confirms that account is a **dev or sandbox** account, not shared with production workloads
   - a budget alarm exists for the account (ask the owner; do not create one yourself)
4. Check the `inputs/` folder has at least one requirement source (requirements, transcript, notes).

## Stop conditions
Stop and tell the owner exactly what is missing if: the config is missing or incomplete, a required tool is missing, credentials don't resolve, or the account is not in the allowlist. Do not continue with partial prerequisites.

See `docs/prerequisites.md` for what the owner needs to set up.
