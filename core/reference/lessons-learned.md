# Lessons learned (generalized, no customer detail)

Distilled from real data-platform engagements. Use them as prompts for design review, not as facts about a new customer's environment. Add a lesson here only after removing customer names, account IDs and data.

## Ingestion (DMS)
- A replication instance is just compute. One instance can host many endpoints and tasks; share it unless hard isolation is needed.
- Public vs private placement is fixed at creation. Changing it means recreating the instance.
- A fresh account needs the DMS VPC service role before the subnet group will create.
- Small instance classes run out of memory on wide or large-object tables, even with limited parallel subtasks. Size up for the heavy load and size down after.
- `DatePartitionEnabled` is not supported for full-load-only tasks; add it only with CDC.
- DMS writes `<bucket-folder>/<schema>/<table>/`, so plan the bronze layout around that.
- Never date-filter identity, vehicle or reference tables. An old row linked to a recent transaction must survive for joins. An empty result after a filter is normal for old-only reference tables; load those in full.

## Networking
- Prefer private paths (peering, VPC endpoints) for bulk or PII data. A Secrets Manager interface endpoint avoids a NAT gateway for a private-only instance.
- A TCP i/o timeout means a firewall (security group or NACL) dropped packets; it is not a credential problem. NACLs are stateless.
- Aurora reader endpoints rotate across instances. Allow-list every reader or use a stable instance endpoint.
- Peering requests expire after 7 days if not accepted; the peer side must accept, add a return route and open its security group.

## Lake design
- One bucket per zone beats one bucket with prefixes: cleaner access control, lifecycle, cost attribution.
- Bronze raw Parquet, silver and gold Iceberg. Bronze stays faithful so everything downstream is rebuildable.
- Silver is the single source of truth; gold never re-joins bronze.
- Tie-break and merge rules (for example match on normalized key first, fuzzy only as a reviewed second pass) belong in a document the customer approves before silver is built.
- Keep unresolved records, tagged `unassigned`, instead of dropping them.

## Process
- Put business rules in one place (config or one module), not inline. Change them there.
- Read IDs as strings, never numbers.
- Do not publish customer names, domains or person names in any output. IDs and aggregates only.
- Ask for a data-definitions session early. Most rework came from metric definitions, not code.
- Record what was validated and what was not run against AWS. Templates are not tested systems.
