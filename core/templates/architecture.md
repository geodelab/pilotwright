# Architecture: <project> pilot

Status: draft | approved by <owner> on <date>. Chosen option: <A/B/C>, see ADR-001.

## 1. Context and goals
-

## 2. Zone model
| Zone | Purpose | Main AWS services | Read by | Written by |
|---|---|---|---|---|
| landing | | | | |
| bronze | | | | |
| silver | | | | |
| gold | | | | |
| serving | | | | |
| AI / ML | | | | |
| governance | | | | |

## 3. End-to-end diagram
```mermaid
flowchart LR
  src[(Source)] -->|ingest| bronze[(Bronze)]
  bronze -->|transform| silver[(Silver)]
  silver -->|model| gold[(Gold)]
  gold -->|query| consumer([Consumer])
```

## 4. Network and security
VPC layout, endpoints, encryption (KMS), IAM roles per job group, secrets, access model (Lake Formation or IAM-only), logging.

## 5. Orchestration and observability
Scheduling, retries, alerts, logs, metrics, alarms.

## 6. Environments and deployment
Accounts, regions, how the pipeline deploys, promotion.

## 7. Resources and naming
| Resource | Name (naming standard) | Module (community, pinned) or raw | Zone |
|---|---|---|---|

## 8. Resources without a module
Raw resources and why no module fits: <list>

## 9. Out of pilot scope
-

## 10. Decisions
ADR index: `adr/`.

## 11. Cost
See `cost-estimate.md`.

## 12. Well-Architected review
See `well-architected-review.md`.

## Validation status
Designed from documentation; not deployed.
