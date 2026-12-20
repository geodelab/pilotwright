#!/usr/bin/env bash
# pilotwright deploy guard. Run before every terraform apply. Read-only.
# Exits 0 only if: deploy.mode is deploy-to-dev, environment is dev, expires_on is set,
# the current AWS account is in aws.allowed_account_ids, and the CLI region matches the config.
# Usage: scripts/guard-deploy.sh [path/to/pilot.config.yaml]

set -euo pipefail
CONFIG="${1:-pilot.config.yaml}"
[ -f "$CONFIG" ] || { echo "BLOCKED: $CONFIG not found"; exit 1; }

eval "$(python3 - "$CONFIG" <<'PY'
import sys, yaml, shlex
c = yaml.safe_load(open(sys.argv[1]))
aws, dep, pil = c.get("aws", {}), c.get("deploy", {}), c.get("pilot", {})
vals = {
  "PROFILE": aws.get("profile", ""),
  "REGION": aws.get("region", ""),
  "ACCOUNTS": ",".join(str(a) for a in aws.get("allowed_account_ids", [])),
  "MODE": dep.get("mode", ""),
  "ENVIRONMENT": dep.get("environment", ""),
  "EXPIRES": str(pil.get("expires_on", "")),
}
for k, v in vals.items():
    print(f"{k}={shlex.quote(str(v))}")
PY
)"

block() { echo "BLOCKED: $1"; exit 1; }

[ "$MODE" = "deploy-to-dev" ] || block "deploy.mode is '$MODE', not deploy-to-dev"
[ "$ENVIRONMENT" = "dev" ] || block "deploy.environment is '$ENVIRONMENT'; pilots deploy to dev only"
[ -n "$EXPIRES" ] || block "pilot.expires_on is not set"
[ -n "$ACCOUNTS" ] || block "aws.allowed_account_ids is empty"

ACCOUNT="$(aws sts get-caller-identity --profile "$PROFILE" --query Account --output text 2>/dev/null)" \
  || block "cannot resolve credentials for profile '$PROFILE'"
case ",$ACCOUNTS," in *",$ACCOUNT,"*) ;; *) block "account ...${ACCOUNT: -4} is not in the allowlist";; esac

CLI_REGION="${AWS_REGION:-${AWS_DEFAULT_REGION:-$(aws configure get region --profile "$PROFILE" 2>/dev/null || true)}}"
if [ -n "$CLI_REGION" ] && [ "$CLI_REGION" != "$REGION" ]; then
  block "profile region '$CLI_REGION' differs from config region '$REGION'"
fi

echo "OK: deploy allowed to account ...${ACCOUNT: -4} in $REGION (dev, expires $EXPIRES)"
echo "ACCOUNT_ID=$ACCOUNT"
