# AGENTS.md

This project uses **pilotwright** to turn customer requirements into a working AWS pilot.

When the user asks to run pilotwright, build a pilot, or analyse the inputs:

1. Read `.pilotwright/core/AGENT.md` completely and follow it. It defines the stages, the gates and the rules.
2. Read `pilot.config.yaml`, then `.pilotwright/core/standards/house-rules.md`, `guardrails.md`, `naming-standards.md` and `terraform-rules.md`.
3. Start with stage 0 (prerequisites) unless `pilot/00-prereqs/prereq-check.md` already shows a passing check.

Hard rules: stop at every gate; change AWS only in stage 6, only in an allowlisted dev account, only after `.pilotwright/scripts/guard-deploy.sh` passes and the user types the account ID; never write credentials anywhere; synthetic data unless the config says otherwise; never claim something works without recorded evidence.
