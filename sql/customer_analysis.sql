-- 1.	TOP CUSTOMERS ANALYSIS
SELECT
    c.CustomerID,
    c.CustomerName,
    ROUND(SUM(f.Sales),2) AS TotalSales,
    ROUND(SUM(f.Profit),2) AS TotalProfit
FROM fact_sales f
JOIN dim_customers c
ON f.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName
ORDER BY TotalSales DESC
LIMIT 10;

