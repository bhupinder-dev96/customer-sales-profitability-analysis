-- 1.	Total Sales
SELECT ROUND(SUM(Sales),2) AS TotalSales FROM fact_sales;

-- 2.	Total Profit
SELECT ROUND(SUM(Profit),2) AS TotalProfit FROM fact_sales;

-- 3.	Total Orders
SELECT COUNT(DISTINCT OrderID) AS TotalOrders FROM fact_sales;

-- 4.	Average Order Value(AOV)
SELECT ROUND(SUM(Sales)/COUNT(DISTINCT OrderID),2) AS AOV FROM fact_sales;

