-- ==========================================================
-- File: 02_category_profit.sql
-- Purpose: Analyze total sales, total costs, and profit margins by product category
-- Author: Roxan (roxan-analyst)
-- ==========================================================

WITH CategoryCosts AS (
    -- Calculate total sales and total cost for each product category
    SELECT 
        pc.ProductCategoryID,
        pc.Name AS CategoryName,
        SUM(sod.LineTotal) AS TotalSales,
        SUM(sod.StandardCost * sod.OrderQty) AS TotalCost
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
    -- Calculate profit margin percentage (rounded to 2 decimals)
    ROUND(((TotalSales - TotalCost) / TotalSales) * 100, 2) AS ProfitMarginPercent
FROM CategoryCosts
ORDER BY Profit DESC;
