# Runbook: <project> pilot

## Overview
What runs, where, on what schedule. Link to `architecture.md`.

## Smoke test (after every deploy)
| # | Check | Expected |
|---|---|---|
| 1 | | |

## Monitoring and alerts
| Alert | Source | Meaning | First action |
|---|---|---|---|

Logs: <log groups>. Query example (CloudWatch Logs Insights):
`fields @timestamp, table_id, message | filter level = "ERROR" | sort @timestamp desc`

## Procedures
### Pipeline failed
### Rerun one table
### Backfill
### Rebuild a table (Iceberg time travel and rollback)
### Stuck lock
### Rotate a secret

## Costs and limits to watch
Budget, alarm threshold, quotas.

## Contacts
Owner: <owner email>. Escalation: <path>.

## Validation status
Procedures not yet executed unless marked.
