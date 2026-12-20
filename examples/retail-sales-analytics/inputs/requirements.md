# Requirements (fictional example)

> This is a made-up example for trying pilotwright. The company, people and numbers are invented.

**Customer:** Example Retail Co., 40 stores and an online shop.

**From the customer's email after the first call:**

We want one place to see sales across stores and online. Today each store sends a nightly CSV export from its point-of-sale system, and the online shop runs on a PostgreSQL database. Finance builds a weekly report in spreadsheets, and it takes two people most of Monday.

What we want from a pilot:
1. Daily sales by store, channel and product category, available by 7 AM.
2. Same-week comparison with last year.
3. Top 20 products by margin each week.
4. Returns rate by category.
5. Our analysts use SQL. Leadership wants a dashboard later, not in the pilot.

Constraints:
- Customer names and emails must not be visible to analysts.
- We are on AWS already (us-east-1) and want to stay serverless where possible.
- The pilot should cost less than a few hundred dollars a month to run.
- We'd like to show it to our CFO in four weeks.
