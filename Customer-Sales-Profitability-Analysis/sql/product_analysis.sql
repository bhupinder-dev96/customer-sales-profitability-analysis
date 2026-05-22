-- 1.	CATEGORY PERFORMANCE
SELECT
p.Category,
ROUND(SUM(f.Sales),2) AS TotalSales,
ROUND(SUM(f.Profit),2) AS TotalProfit
FROM fact_sales f
JOIN dim_products p
ON f.ProductID = p.ProductID
GROUP BY p.Category;

-- 2.	PRODUCT PROFITABILITY
SELECT
    p.ProductName,
    ROUND(SUM(f.Sales),2) AS TotalSales,
    ROUND(SUM(f.Profit),2) AS TotalProfit
FROM fact_sales f
JOIN dim_products p
ON f.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalProfit ASC
LIMIT 10;

-- 3.	DISCOUNT IMPACT ANALYSIS
SELECT
    Discount,
    ROUND(SUM(Sales),2) AS TotalSales,
    ROUND(SUM(Profit),2) AS TotalProfit
FROM fact_sales
GROUP BY Discount
ORDER BY Discount;


