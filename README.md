# SQL Business Analysis - Chinook Database

I used the Chinook database (a sample music store dataset) to practice writing SQL queries that answer actual business questions. The dataset has tables for customers, invoices, tracks, albums, artists, employees, etc.

I wanted to go beyond just basic SELECT statements and work with window functions, CTEs, and CASE statements since those come up a lot in interviews and real work.

## Tools
- MySQL 8.0
- MySQL Workbench
- Chinook sample database

## Queries

| # | Question | SQL Concepts |
|---|---|---|
| 1 | Which countries bring in the most revenue? | JOIN, GROUP BY, ORDER BY |
| 2 | What are the top 5 tracks by sales? | JOIN, LIMIT |
| 3 | How do monthly sales look over time? | DATE_FORMAT, GROUP BY |
| 4 | Who are the biggest spenders? | RANK() window function |
| 5 | What's the running total of sales over time? | SUM() OVER() |
| 6 | Can we group customers into High/Medium/Low? | CASE WHEN |
| 7 | What genre sells best in each country? | CTE + RANK() + PARTITION BY |
| 8 | Which employee handled the most sales? | JOIN across 3 tables |
| 9 | Is revenue growing or dropping year over year? | CTE + LAG() |
| 10 | Which customers stopped buying? | HAVING + DATE_SUB + subquery |

## Key Findings

- USA leads revenue at $523, almost double Canada ($303)
- Rock is the #1 genre in nearly every country. Sweden is the only exception where Latin leads
- Revenue has been flat across years, sitting around $450-480 with no real growth
- About half the customer base (29 out of 59) hasn't purchased in 6+ months
- Most customers fall in the medium spending range. Only 13 crossed into "High"
- Jane Peacock is the top sales rep with $833 in revenue

## Files

- `queries.sql` - all 10 queries
- `insights.md` - detailed findings from each query
- CSV exports of all query results

## What I Picked Up

Window functions were new to me before this project. I'd used GROUP BY and JOINs plenty of times but things like RANK(), LAG(), and PARTITION BY took some getting used to. The year-over-year growth query was the hardest one because I had to combine a CTE with LAG() to pull the previous year's revenue and then do the percentage calculation on top of that.
