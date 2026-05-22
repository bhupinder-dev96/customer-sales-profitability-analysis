-- 1.	CATEGORY PERFORMANCE VIEW
CREATE VIEW vw_category_sales AS
SELECT
p.Category,
ROUND(SUM(f.Sales),2) AS TotalSales,
ROUND(SUM(f.Profit),2) AS TotalProfit
FROM fact_sales f
JOIN dim_products p
ON f.ProductID = p.ProductID
GROUP BY p.Category;

-- 2.	REGION PERFORMANCE VIEW
CREATE VIEW vw_regional_sales AS
SELECT
c.Region,
ROUND(SUM(f.Sales),2) AS TotalSales,
ROUND(SUM(f.Profit),2) AS TotalProfit
FROM fact_sales f
JOIN dim_customers c
ON f.CustomerID = c.CustomerID
GROUP BY c.Region
ORDER BY TotalSales DESC;


-- 3.	MONTHLY SALES TREND VIEW
CREATE VIEW vw_monthly_sales AS
SELECT
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    ROUND(SUM(Sales),2) AS MonthlySales,
    ROUND(SUM(Profit),2) AS MonthlyProfit
FROM fact_sales
GROUP BY YEAR(OrderDate), MONTH(OrderDate);


-- 4.	TOP CUSTOMERS ANALYSIS VIEW
CREATE VIEW vw_top_customers AS
SELECT
    c.CustomerID,
    c.CustomerName,
    ROUND(SUM(f.Sales),2) AS TotalSales,
    ROUND(SUM(f.Profit),2) AS TotalProfit
FROM fact_sales f
JOIN dim_customers c
ON f.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.CustomerName;

-- 5.	CUSTOMER RETENTION ANALYSIS VIEW
CREATE VIEW vw_customer_retention AS
SELECT
    CustomerID,
    COUNT(DISTINCT OrderID) AS TotalOrders
FROM fact_sales
GROUP BY CustomerID;
