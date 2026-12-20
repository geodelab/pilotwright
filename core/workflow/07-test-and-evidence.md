# Stage 7: Test and evidence

**Goal:** prove the pilot meets the customer's success criteria, with evidence a customer can trust.

## Steps
1. Run the pipeline once end to end in dev (start the jobs or workflows the pilot deployed).
2. Run each test in `test-plan.md`. Typical tests:
   - data lands in each zone (object counts, table row counts)
   - quality rules hold (keys unique, no nulls in keys, referential checks)
   - edge cases in the synthetic data were handled as designed
   - each business question in the requirements returns the expected answer (save the query and the result)
   - security checks: buckets block public access, encryption on, roles are scoped
   - a forced failure raises the alert
   - query latency and cost of a typical run, measured, not estimated
3. Record each test in `evidence.md` and `evidence.json`: test ID, requirement ID, command or query, expected, actual, pass/fail, timestamp. Keep raw outputs short; never include secrets, credentials or real personal data.
4. Failed tests stay in the evidence. Fix and rerun, and keep both results.

## Rules
- Only run actions that belong to the pilot (its jobs, its queries). No other changes to the account.
- Measured numbers go in the report. Estimates must be labelled as estimates.
