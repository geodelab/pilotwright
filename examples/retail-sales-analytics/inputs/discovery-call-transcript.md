# Discovery call transcript (fictional example)

> Made up for trying pilotwright. Names and numbers are invented.

**Participants:** Priya (Head of Finance, Example Retail Co.), Tom (IT lead, Example Retail Co.), Consultant.

**Consultant:** How big are the nightly store files?

**Tom:** Around 30 to 50 thousand rows per store per day. Forty stores. They land on an SFTP server right now, around 1 AM.

**Consultant:** And the online shop?

**Tom:** PostgreSQL on Amazon RDS. Maybe 5,000 orders a day. We'd rather not query it directly during the day.

**Priya:** The thing that hurts is returns. Stores record a return as a negative sale with a reason code, online records it in a separate returns table. Nobody trusts the returns number.

**Consultant:** How much history do you need?

**Priya:** Two years, for the same-week-last-year comparison. We have exports going back that far.

**Tom:** Product categories changed in March last year. There's a mapping sheet somewhere.

**Priya:** If the CFO sees the returns rate by category and the margin top 20, and they match what finance expects, that's a yes for us.

**Consultant:** Any compliance rules?

**Tom:** Customer emails and names are personal data. Analysts must not see them. Card data never leaves the POS.

**Consultant:** Who owns the data definitions? For example, what counts as margin?

**Priya:** Finance. I'll send our margin definition. It's sale price minus landed cost, excluding promotions.
