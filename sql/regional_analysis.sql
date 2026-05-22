-- 1.	REGIONAL ANALYSIS

SELECT
c.Region,
ROUND(SUM(f.Sales),2) AS TotalSales,
ROUND(SUM(f.Profit),2) AS TotalProfit
FROM fact_sales f
JOIN dim_customers c
ON f.CustomerID = c.CustomerID
GROUP BY c.Region
ORDER BY TotalSales DESC;
