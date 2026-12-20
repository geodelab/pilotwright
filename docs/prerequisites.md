# Prerequisites

Set these up once. `scripts/check-prereqs.sh` checks most of them for you.

## 1. Tools on your machine
| Tool | Version | Why |
|---|---|---|
| An AI coding agent | Claude Code, Kiro, Cursor, or any agent that reads `AGENTS.md` | runs pilotwright |
| Terraform | 1.6 or later | infrastructure |
| AWS CLI | v2 | credentials and read-only checks |
| Python | 3.10 or later, with `pyyaml` | scripts and synthetic data |
| git | any | version control (recommended) |
| tflint, checkov | optional | extra Terraform checks |

## 2. A dev AWS account
Use a **dedicated dev or sandbox account**, not one shared with production. If you are building for a customer, the pilot can run in their dev account, with their permission, or in yours with synthetic data.

- Set an **AWS Budgets** alarm on the account before you deploy anything.
- Note the account ID. It goes in `aws.allowed_account_ids`.

## 3. Credentials
- Create an AWS CLI profile that points at the dev account, preferably through IAM Identity Center: `aws configure sso --profile pilot-dev`, then `aws sso login --profile pilot-dev`.
- The role needs permission to create the services your pilot uses (for a typical data pilot: S3, Glue, Athena, IAM roles for those services, KMS, CloudWatch, Step Functions, and optionally Redshift Serverless, DMS, Lake Formation). In a sandbox account, a broad developer role is common; in a customer account, agree the role with them.
- **Never paste keys into the agent chat or any file.** pilotwright only uses the profile name.

## 4. Configuration
Copy `config/pilot.config.example.yaml` to your project root as `pilot.config.yaml` and fill it in. Start with `deploy.mode: plan-only`. Switch to `deploy-to-dev` when you are ready to deploy.

## 5. Inputs
Put everything you have from the customer in `inputs/`: requirements, call or meeting transcripts, notes, emails, RFP extracts, diagrams. Remove anything you are not allowed to share with an AI tool, following your own and your customer's policies.

## 6. Check
```bash
scripts/check-prereqs.sh
```
All required checks must say `[ok]` before you start.
