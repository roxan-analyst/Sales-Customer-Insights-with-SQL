# Sales & Customer Insights with SQL (AdventureWorks 2022)

Analysis of the Microsoft AdventureWorks 2022 sample database to answer core sales questions: which product categories drive revenue and profit, who the most valuable customers are, and how sales trend over time.

## Business Questions
- Which product categories generate the highest revenue and profit?
- Who are the most valuable customers? (RFM analysis)
- What are the monthly sales trends and year-over-year growth?
- Which products underperform, and how can inventory be optimized?

## Tools & Methods
- SQL Server Management Studio (SSMS)
- T-SQL: aggregations and multi-table JOINs across the Sales and Production schemas
- Common Table Expressions (CTEs) to keep multi-step logic readable
- Planned: window functions (NTILE for RFM scoring, LAG for year-over-year growth)

## Data Source
[AdventureWorks 2022](https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure) sample database from Microsoft.

## How to Run
1. Download and restore the AdventureWorks 2022 database (`AdventureWorks2022.bak`) in SSMS.
2. Open the scripts in `sql_scripts/` and run them in numerical order.

## Repository Structure
```
sql_scripts/
  01_basic_exploration.sql   Initial data exploration and aggregation
  02_category_profit.sql     Revenue and profit by product category
  03_top_customers.sql       Top 10 customers by revenue (shipped orders)
images/
  02_category_profit.jpg     Output of the category profit query
  03_top_customers.jpg       Output of the top customers query
```

## Key Insights

Profit is gross profit: total sales (line totals after discounts) minus total cost (product standard cost × quantity sold).

| Category | Sales | Profit | Margin |
|---|---|---|---|
| Bikes | $94.65M | $7.94M | 8.38% |
| Accessories | $1.27M | $0.64M | 50.03% |
| Components | $11.80M | $0.49M | 4.15% |
| Clothing | $2.12M | $0.31M | 14.57% |

1. **Bikes dominate revenue but not margin.** Bikes generate $94.65M, about 86% of total sales across the four categories, at a margin of only 8.38%.
2. **Accessories are the most profitable per dollar.** With a 50.03% margin, Accessories earn $0.64M profit from just $1.27M in sales, more than Components ($0.49M) with roughly one-tenth of the revenue.
3. **Components are the weakest category.** $11.80M in sales yields only $0.49M profit (4.15% margin), so pricing or cost structure deserves a closer look.
4. **Clothing sits in the middle.** $2.12M in sales, $0.31M profit, 14.57% margin.

![Category profit results](images/02_category_profit.jpg)

5. **Top customers are driven by order size, not frequency.** The top 10 customers (about 0.05% of 19,119 customers) generated $8.93M, roughly 7.3% of the $123.2M total due on shipped orders. Nine of them placed exactly 12 orders; the one with the fewest (8) still ranks seventh, with an average order value of about $105K.

![Top 10 customers](images/03_top_customers.jpg)

Note: customer revenue uses `TotalDue` (includes tax and freight) on shipped orders, while category sales use `LineTotal` (product revenue after discounts).

## Roadmap
- RFM customer segmentation
- Monthly trend and year-over-year growth
- Inventory and underperforming products

## About the Author
**Roxan** | Aspiring Data Analyst
[LinkedIn](https://www.linkedin.com/in/roxan-analyst)
