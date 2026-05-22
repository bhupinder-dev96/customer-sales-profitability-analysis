-- 1.	Rank Top Customers
WITH customer_sales AS
(
    SELECT
        c.CustomerID,
        c.CustomerName,
        ROUND(SUM(f.Sales),2) AS TotalSales
    FROM fact_sales f
    JOIN dim_customers c
    ON f.CustomerID = c.CustomerID
    GROUP BY c.CustomerID, c.CustomerName
)

SELECT *,
DENSE_RANK() OVER(ORDER BY TotalSales DESC) AS CustomerRank
FROM customer_sales;
