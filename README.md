# Schools in the Northern Territory

![Power BI dashboard](dashboard.png)

Interactive version: https://bmrzz.github.io/nt-education-power-bi-dashboard/

I built this Power BI dashboard to answer a simple question: what does school education look like in the Northern Territory?

I used public ACARA School Profile 2026 data, cleaned and analysed it with SQL in DB Browser for SQLite, then built the dashboard in Power BI.

## Key findings

- The NT has **194 schools** and **39,892 students**.
- **Government** runs **150 schools (77%)**. Independent schools are 26 and Catholic schools are 18.
- **Combined** schools are the biggest type: **106 (55%)**, followed by Primary 58, Secondary 24 and Special 6.
- **Very Remote** schools are **89 (46%)**, almost half. Outer Regional is 64 and Remote is 41.
- The biggest school is **Darwin High School**, with **1,910 students**.

## What I did

1. Downloaded ACARA School Profile 2026.
2. Imported the data into DB Browser for SQLite.
3. Wrote SQL queries using `SELECT`, `WHERE`, `COUNT`, `SUM`, `GROUP BY`, `ORDER BY` and `LIMIT`.
4. Created a clean table with only the columns needed for the dashboard.
5. Exported the clean table to CSV and loaded it into Power BI.
6. Built KPI cards, a state slicer, and bar charts by sector, school type, remoteness and top 5 biggest schools.

## Tools

- SQL (SQLite / DB Browser)
- Power BI
- Excel

## Data source

ACARA School Profile 2026, Australian Curriculum, Assessment and Reporting Authority.

## What I learned

- Names go on the Y-axis, numbers go on the X-axis.
- A visual filter changes one card only, like a SQL `WHERE` clause.
- Data labels outside the bar end are easier to read.
- I checked every Power BI number against my SQL result before publishing.

Author: Bimarsh Subedi, Darwin, NT.
