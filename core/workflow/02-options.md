# Stage 2: Solution options

**Goal:** a real choice, with trade-offs, before detailed design.

## Steps
1. Propose two or three distinct options, different in shape, for example:
   - batch vs near-real-time ingestion
   - lakehouse (Apache Iceberg or Amazon S3 Tables, queried with Amazon Athena or Spark) vs warehouse-centred (Amazon Redshift Serverless) vs hybrid
   - serverless vs provisioned
   - how much to pre-model (full bronze/silver/gold vs thin raw layer plus views)
2. If the owner gave an idea, make it one option and score it fairly. Say plainly where you disagree and why.
3. Fill `solution-options.md`: description, Mermaid sketch, AWS services, pros, cons, risks, rough monthly cost band for the pilot, effort, and fit with each requirement ID.
4. Score options in a table with visible weights and reasons. No black-box scores.
5. Check current AWS features, quotas and regional availability in AWS documentation before relying on them.
6. Prefer the option that proves the customer's success criteria in the smallest pilot. A pilot is a demo of value, not a platform.
7. Recommend one option and state what would change the recommendation.

## Gate G2
Present the options side by side and the recommendation. Wait for the owner to pick. Record the decision as ADR-001.
