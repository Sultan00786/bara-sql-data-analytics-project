# SQL Data Warehouse Analytics

Advanced SQL analysis on a sales data warehouse built with SQL Server and a Bronze / Silver / Gold (medallion) architecture. The queries turn the Gold-layer star schema into business insights: sales trends over time, running totals, product performance versus averages and prior years, and category contribution to total sales.

---

## Analyses

| File | Analysis | Techniques |
| --- | --- | --- |
| `01_change_overt_time.sql` | Monthly sales trend: total sales by year and month | `YEAR()`, `MONTH()`, `SUM()`, `GROUP BY`, null-date filtering |
| `02_cumulative analysis.sql` | Running total of sales and moving average price per month, resetting each year | Subquery, `DATETRUNC()`, window functions (`SUM() OVER`, `AVG() OVER`, `PARTITION BY`, `ORDER BY`) |
| `03_performance analysis.sql` | Yearly sales per product compared with the product's average and with the previous year | Multiple CTEs, `JOIN`, `AVG() OVER`, `LAG()`, `CASE WHEN` |
| `04_ part to whole ana.sql` | Share of each product category in overall sales (%) | CTE, `LEFT JOIN`, `SUM() OVER ()`, percentage calculation |

### What each query answers

- **Change over time:** How do total sales move month by month and year by year?
- **Cumulative analysis:** How much have we sold so far this year, and how is the average price trending?
- **Performance analysis:** Is each product doing better or worse than its own average (`Above Avg` / `Below Avg`), and how did it change versus last year?
- **Part-to-whole:** Which categories contribute most to total sales?

## Data Model

The queries run on the **Gold layer**, a star schema:

| Table | Type | Used for |
| --- | --- | --- |
| `gold.fact_sales` | Fact | Orders, order dates, sales amount, price, product key |
| `gold.dim_products` | Dimension | Product name, category |
| `gold.dim_customers` | Dimension | Customer details and creation date |

```
bronze (raw CRM / ERP data)  ──►  silver (cleaned, standardised)  ──►  gold (analytics-ready star schema)
```

## Project Structure

```
.
├── 01_change_overt_time.sql        # Monthly sales trend
├── 02_cumulative analysis.sql      # Running totals & moving average
├── 03_performance analysis.sql     # Product performance vs. average and prior year
├── 04_ part to whole ana.sql       # Category share of total sales
├── 01_change_over_time.csv         # Exported result of the first query
├── datasets/                       # Database backup and CSV files for bronze, silver and gold layers
├── scripts/                        # Database setup and full analysis script suite
├── docs/                           # Project roadmap and notes
├── LICENSE
└── README.md
```

## Tech Stack

- **SQL Server (T-SQL)** and SQL Server Management Studio (SSMS)
- Window functions, CTEs, joins, aggregations, date functions

> `DATETRUNC()` requires **SQL Server 2022 or later**.

## Getting Started

1. Install SQL Server (2022+) and SSMS.
2. Restore `datasets/DataWarehouseAnalytics.bak`, or run `scripts/00_init_database.sql` and import the CSV files.
3. Open any `.sql` file in SSMS, select the `DataWarehouseAnalytics` database and run it.

## Skills Demonstrated

- Time-series aggregation and trend analysis
- Window functions: running totals, moving averages, `LAG`, partitioned calculations
- CTE-based, step-by-step query design
- Year-over-year and benchmark-versus-average comparisons
- Part-to-whole (percentage contribution) analysis
- Working with a star schema (fact and dimension tables)

## Acknowledgements

The dataset, database setup scripts, project roadmap and the extended analysis script suite in `datasets/`, `scripts/` and `docs/` come from the open-source **SQL Data Analytics** project by Baraa Khatib Salkini (Data With Baraa). I worked through the analyses on my own in the four root-level `.sql` files. Licensed under the terms in `LICENSE`.