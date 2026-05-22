-- MONTHLY SALES TREND
SELECT
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    ROUND(SUM(Sales),2) AS MonthlySales,
    ROUND(SUM(Profit),2) AS MonthlyProfit
FROM fact_sales
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY OrderYear, OrderMonth;

