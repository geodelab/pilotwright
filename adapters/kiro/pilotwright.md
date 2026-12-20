---
inclusion: manual
---

# pilotwright

Attach this steering file (`#pilotwright`) when you want to turn customer requirements, transcripts and notes into a working AWS pilot.

Read these completely before doing anything:

#[[file:.pilotwright/core/AGENT.md]]
#[[file:.pilotwright/core/standards/house-rules.md]]
#[[file:.pilotwright/core/standards/guardrails.md]]
#[[file:.pilotwright/core/standards/naming-standards.md]]
#[[file:.pilotwright/core/standards/terraform-rules.md]]

Stage playbooks are in `.pilotwright/core/workflow/`, templates in `.pilotwright/core/templates/`. Configuration is `pilot.config.yaml`; inputs are in `inputs/`; write output under `pilot/`.

Stop at every gate. Change AWS only in stage 6, only after `.pilotwright/scripts/guard-deploy.sh` passes and the user types the account ID. Never write credentials anywhere.
