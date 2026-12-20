# Stage 4: Zone documents and data-flow diagrams

**Goal:** one short README and one data-flow diagram per zone, so each zone makes sense on its own.

## For each zone
1. `pilot/04-zones/<zone>/README.md` from `zone-readme.md`: purpose and entry/exit rule, AWS resources and names, data format and layout, who reads and writes (roles), what is forbidden, quality checks, how to run and rerun, and the "pattern to copy" for remaining flows.
2. `pilot/04-zones/<zone>/dfd.md` from `zone-dfd.md`, in Mermaid: external entities, processes, stores, labelled flows (**what** moves and **how**), and zone boundaries.
3. A top-level DFD in `architecture.md` that connects all zones.

## Checks before moving on
- [ ] Every zone has a README and a DFD, with the same names in both
- [ ] Names match the naming standard
- [ ] No flow goes from bronze or raw straight to gold or serving
- [ ] Every flow is labelled
- [ ] Mermaid blocks render without errors
