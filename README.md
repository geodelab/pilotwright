# pilotwright

**Give it the requirements. Get a working AWS pilot and a report you can show your customer.**

pilotwright is an open-source agent kit for consultants, architects and engineers who need to show a customer a working pilot, fast. Drop in what you have — written requirements, pre-sales call transcripts, meeting notes, emails — and your AI coding agent takes it from there:

1. analyses the requirements and asks what is missing
2. proposes options and designs the architecture on AWS
3. documents every data zone with a README and a data-flow diagram
4. writes the Terraform
5. **optionally** deploys it to your dev account, runs it on synthetic data and records evidence
6. produces an **HTML report** for the customer: what they asked for, what was built, live results, cost, and what's next
7. hands over a pack so a team can take it further

It runs in **Claude Code, Kiro, Cursor**, or any agent that reads `AGENTS.md`. The rules live in one folder, so every tool behaves the same.

> Status: Day 1 (v0.1). The workflow, rules, templates, scripts and wrappers are written. The installer and scripts are tested locally. **A full end-to-end pilot, including the dev deploy, has not been run through it yet.** Expect rough edges and please report them.

## How it works

```
 inputs/                      pilotwright (your AI agent + .pilotwright rules)                    outputs
 requirements   ─┐   0 prereqs ─ 1 intake ─G1─ 2 options ─G2─ 3 architecture ─ 4 zones ─ 5 terraform ─G3─┐
 transcripts    ─┼─▶                                                                                      │
 notes, emails  ─┘   ┌────────────────────────────────────────────────────────────────────────────────────┘
                     └─ 6 deploy to dev (optional) ─G4─ 7 test + evidence ─ 8 HTML report ─G5─ 9 handoff
```

You approve at five gates. Deploying needs you to type the target account ID, and a guard script refuses any account that isn't in your allowlist.

## Quick start

```bash
git clone https://github.com/<you>/pilotwright
cd pilotwright
scripts/install.sh ~/pilots/acme-sales all      # copies the kit into a project folder

cd ~/pilots/acme-sales
# 1. fill in pilot.config.yaml (start with deploy.mode: plan-only)
# 2. drop requirements, transcripts and notes into inputs/
.pilotwright/scripts/check-prereqs.sh
```

Then open the folder in your agent and say: **"Run pilotwright on the inputs."**

Want to try it without a customer? Copy `examples/retail-sales-analytics/inputs/` into your project's `inputs/`. It's a fictional retailer with a requirements email and a discovery-call transcript.

## Prerequisites

See [docs/prerequisites.md](docs/prerequisites.md). In short: an AI coding agent, Terraform 1.6+, AWS CLI v2, Python 3.10+ with PyYAML, and — only if you want it to deploy — a **dedicated dev AWS account** with a budget alarm and an AWS CLI profile.

## What you get

```
pilot/
  01-intake/        requirements analysis, requirements, open questions, inputs log
  02-options/       2-3 options, scored, with a recommendation
  03-architecture/  architecture, ADRs, Well-Architected review, cost estimate
  04-zones/<zone>/  README and Mermaid data-flow diagram per zone
  05-terraform/     Terraform + synthetic data generator
  06-deploy/        plan summary, deploy log, teardown
  07-evidence/      test plan and results (markdown + JSON)
  08-report/        report.html for the customer
  09-handoff/       handoff, team tasks, learning path, runbook
```

## Safety model

| Guardrail | How |
|---|---|
| Nothing changes AWS until stage 6 | everything before it is read-only |
| Dev only, allowlisted accounts only | `scripts/guard-deploy.sh` checks the live AWS identity against `aws.allowed_account_ids` before every apply |
| You approve the exact plan | the agent applies a saved plan only, after you type the account ID |
| No credentials in files or prompts | the agent uses your AWS CLI profile |
| Synthetic data by default | real data only if you set `data.mode: customer-approved` |
| Everything is findable and removable | every resource is tagged `Pilot` and `ExpiresOn`; teardown is documented |
| No over-claiming | every document ends with a validation status; the report shows measured results only |

Your organization has its own standards? Put them in `core/standards/house-rules.md` (for example: a private module registry, extra tags, or "deploy through our pipeline only", which sets `deploy.mode: plan-only`).

## Repository layout

| Path | What |
|---|---|
| `core/AGENT.md` | the agent's role, rules, stages and gates |
| `core/workflow/` | one playbook per stage |
| `core/standards/` | guardrails, naming, Terraform rules, Well-Architected checklist, house rules |
| `core/templates/` | every document, plus `report.html` |
| `core/reference/lessons-learned.md` | lessons from real data-platform projects |
| `adapters/` | `AGENTS.md`, Claude skill, Kiro steering file, Cursor rule |
| `scripts/` | `install.sh`, `check-prereqs.sh`, `guard-deploy.sh` |
| `config/` | `pilot.config.example.yaml` |
| `examples/` | fictional inputs to try it |

## Roadmap

- Run complete example pilots end to end and publish their reports
- Pilot recipes: lakehouse analytics, near-real-time ingestion, RAG over documents, AI agents over governed data
- A validator that checks names and tags in the Terraform plan against the standard
- More clouds' worth of lessons in `core/reference/`

## Contributing

Issues and pull requests are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

Apache-2.0. Not affiliated with or endorsed by Amazon Web Services. AWS and related marks belong to Amazon.com, Inc. or its affiliates.
