# Stage 8: Customer report

**Goal:** a single HTML page the owner can send or present to the customer.

## Steps
1. Copy `core/templates/report.html` to `pilot/08-report/report.html` and fill every `{{placeholder}}`. Remove sections that do not apply; never leave a placeholder.
2. Content, in this order:
   - what the customer asked for, in their words (from the inputs)
   - what was built, with the architecture diagram
   - requirement coverage: each requirement, how the pilot meets it, and the evidence (test ID)
   - live results: the business questions and their actual answers from stage 7
   - security and governance in place
   - measured cost of the pilot and an estimated range for production
   - what was **not** tested or built, plainly
   - path to production: the next steps, roughly sized
3. Write for the customer: plain words, outcomes first, technical detail in an appendix.
4. Mask account IDs (show only the last 4 digits) unless the owner asks otherwise. No credentials, no real personal data.
5. If nothing was deployed (`plan-only`), the report says so at the top and shows the design and the plan instead of live results.

## Gate G5
The owner reviews the report before it goes to the customer. Apply their changes and log them.
