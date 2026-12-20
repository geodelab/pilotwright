# Stage 3: Architecture

**Goal:** a complete, reviewable design of the chosen option.

## Steps
1. Write `architecture.md` from the template: context, goals, zones, services per zone, network and security, identity and access, orchestration, observability, and what is out of the pilot's scope.
2. Choose zones from the requirement. Default: landing, bronze, silver, gold, serving; add AI/ML and governance zones when needed. Drop or rename zones that don't fit, with an ADR.
3. Write an ADR for every significant decision: storage format, catalog and access model, ingestion, orchestration, compute, naming exceptions, security boundaries.
4. Apply `naming-standards.md` (or house rules). Flag any name type it does not cover.
5. Map every resource to a pinned Terraform module where a good one exists (`terraform-rules.md`); list raw resources and why.
6. Run `well-architected-checklist.md`; write `well-architected-review.md`.
7. Write `cost-estimate.md`: each billable component, the assumption behind its quantity, and a monthly range for the pilot **and** a rough range for production. Mark every number as an estimate.
8. Draw the end-to-end architecture in Mermaid inside `architecture.md`.

## Gate G3
Present the architecture in one paragraph, the top five ADR titles, the cost ranges and anything you are unsure of. Stages 4 and 5 happen inside this gate.
