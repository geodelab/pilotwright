#!/usr/bin/env bash
# pilotwright prerequisite check. Read-only: it changes nothing locally or in AWS.
# Usage: scripts/check-prereqs.sh [path/to/pilot.config.yaml]

set -uo pipefail
CONFIG="${1:-pilot.config.yaml}"
FAIL=0

ok()   { printf "  [ok]   %s\n" "$1"; }
warn() { printf "  [warn] %s\n" "$1"; }
bad()  { printf "  [FAIL] %s\n" "$1"; FAIL=1; }

echo "== Tools"
command -v terraform >/dev/null && ok "terraform $(terraform version | head -1 | awk '{print $2}')" || bad "terraform not found (need >= 1.6)"
command -v aws >/dev/null && ok "$(aws --version 2>&1 | awk '{print $1}')" || bad "AWS CLI v2 not found"
command -v python3 >/dev/null && ok "python3 $(python3 -c 'import sys;print(sys.version.split()[0])')" || bad "python3 not found (need >= 3.10)"
python3 -c "import yaml" 2>/dev/null && ok "PyYAML installed" || bad "PyYAML missing: pip install pyyaml"
command -v git >/dev/null && ok "git" || warn "git not found (recommended)"
command -v tflint >/dev/null && ok "tflint" || warn "tflint not found (optional)"
command -v checkov >/dev/null && ok "checkov" || warn "checkov not found (optional)"

echo "== Config"
if [ ! -f "$CONFIG" ]; then
  bad "$CONFIG not found. Copy config/pilot.config.example.yaml to the project root as pilot.config.yaml"
  echo; echo "Result: FAILED"; exit 1
fi
read -r PROFILE REGION MODE ACCOUNTS <<<"$(python3 - "$CONFIG" <<'PY'
import sys, yaml
c = yaml.safe_load(open(sys.argv[1]))
aws = c.get("aws", {}); dep = c.get("deploy", {})
print(aws.get("profile",""), aws.get("region",""), dep.get("mode",""), ",".join(str(a) for a in aws.get("allowed_account_ids", [])))
PY
)"
[ -n "$PROFILE" ] && ok "aws.profile = $PROFILE" || bad "aws.profile missing"
[ -n "$REGION" ] && ok "aws.region = $REGION" || bad "aws.region missing"
case "$MODE" in plan-only|deploy-to-dev) ok "deploy.mode = $MODE";; *) bad "deploy.mode must be plan-only or deploy-to-dev";; esac
[ -n "$ACCOUNTS" ] && ok "allowed accounts configured" || bad "aws.allowed_account_ids is empty"

echo "== AWS identity (read-only: sts get-caller-identity)"
ACCOUNT="$(aws sts get-caller-identity --profile "$PROFILE" --query Account --output text 2>/dev/null || true)"
if [ -z "$ACCOUNT" ] || [ "$ACCOUNT" = "None" ]; then
  if [ "$MODE" = "deploy-to-dev" ]; then bad "credentials for profile '$PROFILE' do not resolve (log in, e.g. aws sso login --profile $PROFILE)"
  else warn "credentials for '$PROFILE' do not resolve; fine for plan-only without terraform plan"; fi
else
  case ",$ACCOUNTS," in *",$ACCOUNT,"*) ok "account ...${ACCOUNT: -4} is in the allowlist";;
    *) bad "account ...${ACCOUNT: -4} is NOT in aws.allowed_account_ids";; esac
fi

echo "== Inputs"
if [ -d inputs ] && [ -n "$(ls -A inputs 2>/dev/null)" ]; then ok "inputs/ has $(ls -1 inputs | wc -l | tr -d ' ') file(s)"; else bad "inputs/ is empty: add requirements, transcripts or notes"; fi

echo
[ "$FAIL" -eq 0 ] && echo "Result: OK" || echo "Result: FAILED"
exit "$FAIL"
