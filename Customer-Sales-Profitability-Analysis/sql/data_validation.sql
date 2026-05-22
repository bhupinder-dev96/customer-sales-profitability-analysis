-- 1.	TOTAL RECORDS CHECK
SELECT COUNT(*) FROM fact_sales;
-- Total sales records 5000

SELECT COUNT(*) FROM dim_customers;
-- Total customers 500

SELECT COUNT(*) FROM dim_products;
-- 	Total products 108


-- 2.	DUPLICATES CHECK
SELECT CustomerID, COUNT(*) FROM dim_customers GROUP BY CustomerID HAVING COUNT(*) > 1;

SELECT ProductID, COUNT(*) FROM dim_products GROUP BY ProductID HAVING COUNT(*) > 1;

SELECT OrderID, COUNT(*) FROM fact_sales GROUP BY OrderID HAVING COUNT(*) > 1;


-- 3.	NULL VALUES CHECK
SELECT
SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS Null_Customers,
SUM(CASE WHEN ProductID IS NULL THEN 1 ELSE 0 END) AS Null_Products,
SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Null_Sales
FROM fact_sales;

SELECT SUM(CASE WHEN CustomerName IS NULL THEN 1 ELSE 0 END) AS Null_CustomerName FROM dim_customers;

SELECT SUM(CASE WHEN ProductName IS NULL THEN 1 ELSE 0 END) AS Null_ProductName FROM dim_products;


-- 4.	BUSINESS VALIDATION CHECK

-- Negative Sales Check
SELECT * FROM fact_sales WHERE Sales < 0;

-- Negative Quantity Check
SELECT * FROM fact_sales WHERE Quantity <= 0;

-- Profit Validation
SELECT * FROM fact_sales WHERE Profit IS NULL;
