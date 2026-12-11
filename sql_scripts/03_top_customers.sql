-- ==========================================================
-- File: 03_top_customers.sql
-- Purpose: Find the top 10 customers by revenue from shipped orders
-- Database: AdventureWorks 2022
-- Author: Roxan (roxan-analyst)
--
-- Definitions:
--   Shipped orders = SalesOrderHeader.Status = 5
--   TotalRevenue   = SUM(TotalDue), which includes tax and freight
-- ==========================================================

SELECT TOP 10
    c.CustomerID,
    -- Store accounts show the store name; individual customers show their own name
    COALESCE(s.Name, p.FirstName + ' ' + p.LastName, 'Unknown') AS CustomerName,
    COUNT(*)          AS OrderCount,
    SUM(soh.TotalDue) AS TotalRevenue
FROM Sales.Customer AS c
JOIN Sales.SalesOrderHeader AS soh ON soh.CustomerID = c.CustomerID
LEFT JOIN Person.Person AS p ON p.BusinessEntityID = c.PersonID
LEFT JOIN Sales.Store   AS s ON s.BusinessEntityID = c.StoreID
WHERE soh.Status = 5   -- shipped orders only
GROUP BY c.CustomerID, s.Name, p.FirstName, p.LastName
ORDER BY TotalRevenue DESC;
