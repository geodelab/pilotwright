# Terraform rules

Defaults for every pilot. If `house-rules.md` names an internal module registry, tag policy or pipeline, follow that instead.

| # | Rule |
|---|---|
| 1 | Pin Terraform (`required_version`) and the AWS provider (`~>` to a minor version). Commit `.terraform.lock.hcl`. |
| 2 | Prefer well-maintained community modules (for example `terraform-aws-modules`) pinned to an exact version, or plain resources when a module adds nothing. Never point at a branch. |
| 3 | Tags through `default_tags` on every provider block; `Name` on each resource. |
| 4 | Names from `local.name_prefix = "${var.project}-${var.environment}"`. |
| 5 | `environment` is validated to `dev` for pilots. |
| 6 | No secrets in `.tf` or `.tfvars`. Use Secrets Manager, managed passwords (`manage_master_user_password`) or runtime reads. |
| 7 | State is never committed. Local state (git-ignored) for a single-person dev pilot, or the S3 backend set in the config. |
| 8 | Apply only a saved plan (`-out=tfplan`), and only in stage 6. |

## Root module pattern

```hcl
variable "environment" {
  type = string
  validation {
    condition     = var.environment == "dev"
    error_message = "Pilots deploy to dev only."
  }
}

variable "expires_on" {
  type = string
  validation {
    condition     = can(regex("^\\d{4}-\\d{2}-\\d{2}$", var.expires_on))
    error_message = "expires_on must be YYYY-MM-DD."
  }
}

locals {
  name_prefix = "${var.project}-${var.environment}"
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = var.project
      Environment = var.environment
      Owner       = var.owner
      ManagedBy   = "terraform"
      Pilot       = var.pilot_name
      ExpiresOn   = var.expires_on
    }
  }
}
```

## Output folder

```
pilot/05-terraform/
  versions.tf  providers.tf  variables.tf  locals.tf  main.tf  outputs.tf
  dev.tfvars   README.md     data/
```
