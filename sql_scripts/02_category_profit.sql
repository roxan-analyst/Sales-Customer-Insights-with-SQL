-- ==========================================================
-- File: 02_category_profit.sql
-- Purpose: Analyze total sales, total cost, and profit margin by product category
-- Database: AdventureWorks 2022
-- Author: Roxan (roxan-analyst)
--
-- Definitions:
--   TotalSales = SUM(LineTotal), i.e. revenue after line discounts
--   TotalCost  = SUM(Product.StandardCost * OrderQty)
--   Profit     = TotalSales - TotalCost (gross profit based on standard cost)
-- ==========================================================

WITH CategoryCosts AS (
    -- Calculate total sales and total cost for each product category
    SELECT
        pc.ProductCategoryID,
        pc.Name AS CategoryName,
        SUM(sod.LineTotal) AS TotalSales,
        SUM(p.StandardCost * sod.OrderQty) AS TotalCost
    FROM Sales.SalesOrderDetail AS sod
    JOIN Production.Product AS p
        ON p.ProductID = sod.ProductID
    JOIN Production.ProductSubcategory AS ps
        ON ps.ProductSubcategoryID = p.ProductSubcategoryID
    JOIN Production.ProductCategory AS pc
        ON pc.ProductCategoryID = ps.ProductCategoryID
    GROUP BY
        pc.ProductCategoryID,
        pc.Name
)
SELECT
    ProductCategoryID,
    CategoryName,
    TotalSales,
    TotalCost,
    (TotalSales - TotalCost) AS Profit,
    -- Profit margin percentage (rounded to 2 decimals)
    ROUND(((TotalSales - TotalCost) / TotalSales) * 100, 2) AS ProfitMarginPercent
FROM CategoryCosts
ORDER BY Profit DESC;
