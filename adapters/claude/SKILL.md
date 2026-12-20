---
name: pilotwright
description: Turn customer requirements, call transcripts and notes into a working AWS pilot - requirement analysis, options, architecture with ADRs, per-zone docs and data-flow diagrams, Terraform, optional deploy to an allowlisted dev account, tests with evidence, and an HTML report for the customer. Use when the user says "run pilotwright", "build a pilot", "analyse these requirements", or drops requirements or transcripts in inputs/.
---

# pilotwright

The instructions live in `.pilotwright/core/`. This file only points there.

1. Read `.pilotwright/core/AGENT.md` completely and follow it.
2. Read `pilot.config.yaml`, then `.pilotwright/core/standards/house-rules.md`, `guardrails.md`, `naming-standards.md` and `terraform-rules.md`.
3. Use the stage playbooks in `.pilotwright/core/workflow/` and the templates in `.pilotwright/core/templates/`. Write output under `pilot/`.
4. Stop at every gate. Gate G4 (deploy) needs the user to type the account ID.

If `.pilotwright/` is missing, tell the user to run `scripts/install.sh` from the pilotwright repository, and stop.

Never write credentials anywhere. Change AWS only in stage 6, after `.pilotwright/scripts/guard-deploy.sh` passes.
