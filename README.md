# Sales & Customer Insights with SQL (AdventureWorks 2022)

Analysis of the AdventureWorks 2022 sample database to answer core
sales questions: which categories drive revenue and profit, who the
most valuable customers are, and how sales trend over time.

## Business Questions
- Which product categories generate the highest revenue and profit?
- Who are the most valuable customers? (RFM analysis)
- What are the monthly sales trends and year-over-year growth?
- Which products underperform, and how can inventory be optimized?

## Tools & Methods
- SQL Server Management Studio (SSMS), T-SQL
- CTEs for readable multi-step logic
- Window functions (NTILE, LAG) for RFM scoring and YoY growth
- Multi-table JOINs across the Sales and Production schemas

## How to Run
1. Restore the AdventureWorks 2022 database (`AdventureWorks2022.bak`) in SSMS.
2. Run the scripts in `sql_scripts/` in numerical order.

## Key Insights
_(add 3–5 insights with real numbers)_

## Roadmap
- RFM customer segmentation
- Monthly trend and YoY analysis
- Inventory and underperforming products