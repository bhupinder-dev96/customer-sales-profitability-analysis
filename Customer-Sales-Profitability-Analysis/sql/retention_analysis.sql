-- 1.	CUSTOMER RETENTION ANALYSIS
Repeat Customers
SELECT
    CustomerID,
    COUNT(DISTINCT OrderID) AS TotalOrders
FROM fact_sales
GROUP BY CustomerID
HAVING COUNT(DISTINCT OrderID) > 1;

RETENTION RATE
SELECT
ROUND(
    COUNT(DISTINCT CASE WHEN OrderCount > 1 THEN CustomerID END)
    * 100.0 /
    COUNT(DISTINCT CustomerID),2
) AS RetentionRate
FROM
(
    SELECT
        CustomerID,
        COUNT(DISTINCT OrderID) AS OrderCount
    FROM fact_sales
    GROUP BY CustomerID
) t;

