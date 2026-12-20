# Stage 1: Intake

**Goal:** turn whatever the owner has into approved, unambiguous requirements.

## Inputs (anything in `inputs/`)
Written requirements, call or meeting transcripts (pre-sales, discovery, phone calls), notes, emails, RFPs, existing architecture diagrams, sample or anonymized data, and the owner's own ideas.

## Steps
1. Read every input fully. Log each in `inputs-log.md` (name, type, date, what it contributed).
2. Transcripts are noisy. Extract only what the customer actually said or agreed: needs, pains, systems, numbers, deadlines. Mark each extracted item with the input it came from. Never invent a quote.
3. Fill `requirements-analysis.md`: scope in and out, deliverables, success criteria, constraints, risky or vague statements, and gaps between the inputs and what a design needs.
4. Draft `requirements.md`: functional, data (sources, volumes, freshness, history), consumers, non-functional (security, availability, latency, cost), compliance, and how the customer will judge the pilot a success.
5. Keep the owner's ideas as **preferences**, separate from requirements, so the options stage can honour or challenge them.
6. Write `open-questions.md`, grouped as blocking, important, nice to know. These facts are always needed; each missing one is blocking:
   - data sources and access method
   - volumes and history to load
   - freshness (batch or near-real-time)
   - consumers (BI, API, ML, AI agents) and their latency needs
   - sensitive data and compliance rules
   - what the customer must see in the demo to say yes
   - time box and budget for the pilot

## Gate G1
Present the analysis in five lines, the blocking questions, and the draft requirements. Wait for answers and approval. Do not design until every blocking question is answered or the owner accepts a written assumption for it.
