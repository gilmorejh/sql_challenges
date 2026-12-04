Danny's Diner — 8 Week SQL Challenge

SQL Server analysis of Case Study #1 from the [8 Week SQL Challenge](https://8weeksqlchallenge.com/case-study-1/), with a completed Power BI report. The project builds the case study tables and uses SQL to examine customer purchases, spending, and loyalty activity.

## Business problem

Danny's Diner wants to understand customer visit and purchasing patterns, how much customers spend, and which menu items they prefer. Those insights can support decisions about customer experience and the restaurant's loyalty program.

## Project files

| File | Purpose |
| --- | --- |
| [`dannys_diner_inital_setup.sql`](dannys_diner_inital_setup.sql) | Creates the `dannys_diner` schema and the sample `sales`, `menu`, and `members` tables, then loads the case study data. |
| [`dannys_diner_challenge.sql`](dannys_diner_challenge.sql) | Inspects the tables and runs the customer and loyalty analysis described below. |
| [`dannys_diner.pbix`](dannys_diner.pbix) | Completed Power BI report for the project. |

## Dataset

The sample data is from the case study and includes customers A, B, and C; menu items sushi, curry, and ramen; and sales dated January and February 2021. The tables in the `dannys_diner` schema are:

| Table | Description |
| --- | --- |
| `sales` | One row per purchased item, with customer ID, order date, and product ID. |
| `menu` | Product IDs, product names, and prices. |
| `members` | Loyalty-program join dates for customers A and B. |

## SQL analysis

The challenge script reviews the source tables and joins sales to menu and membership data. Its analysis includes:

- Total spend by customer
- Purchase-row counts by customer (see note below)
- First order date and item or items purchased on that date
- Items purchased before loyalty membership and total pre-membership spend
- Points for post-join purchases, including the sushi multiplier
- January points with double points during the first membership week
- A transaction-level view with product, price, and member status

The scripts use SQL Server syntax, including `GO`, `OBJECT_ID`, and `DATEADD`.

### Interpretation notes

- The query labeled “Number of days customers visited” uses `COUNT(order_date)`. Since each row represents an item purchased, this counts purchase rows rather than distinct visit dates. Customers who purchased multiple items on one day are counted multiple times.
- The standard loyalty-points query filters to orders strictly after the join date (`order_date > join_date`), so it excludes purchases on the join date.
- The “items purchased before becoming a member” query returns all pre-join purchases; it does not isolate only the final item before joining.
- The challenge's most-purchased-item questions, first purchase after joining, total pre-membership item counts, and member-only ranking bonus are not present in the challenge SQL script.
- The first-week bonus query covers eligible member purchases through January 2021, matching the challenge's end-of-January question.

## Findings from the sample data

The setup script loads the case study's sample records, and the challenge script calculates the following spend totals by customer:

| Customer | Total spend |
| --- | ---: |
| A | $76 |
| B | $74 |
| C | $36 |

The post-join points query returns 360 points for A and 440 for B, because it excludes purchases made on the join date. The January first-week bonus query returns 660 points for A and 320 for B. These values follow the filters and calculations in the submitted SQL script.

## Power BI

A Power BI report for Danny's Diner is included as [`dannys_diner.pbix`](dannys_diner.pbix). It complements the SQL analysis with a report/dashboard. The specific visuals and measures are not described here because they are not documented in the available project files.

## Source

- [8 Week SQL Challenge — Case Study #1: Danny's Diner](https://8weeksqlchallenge.com/case-study-1/)
- [Project repository](https://github.com/gilmorejh/sql_challenges/tree/main/Dannys_Diner)

This is an independent learning project using the case study and sample data published by Data With Danny.
