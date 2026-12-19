SELECT *
FROM workspace.default.sample_superstore
LIMIT 10;

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales),2) AS total_sales,
    ROUND(SUM(Profit),2) AS total_profit,
    ROUND(AVG(Discount),2) AS average_discount
FROM workspace.default.sample_superstore;

SELECT
    Region,
    ROUND(SUM(Sales),2) AS total_sales,
    ROUND(SUM(Profit),2) AS total_profit
FROM workspace.default.sample_superstore
GROUP BY Region
ORDER BY total_sales DESC;

SELECT
    Category,
    ROUND(SUM(Sales),2) AS total_sales,
    ROUND(SUM(Profit),2) AS total_profit
FROM workspace.default.sample_superstore
GROUP BY Category
ORDER BY total_profit DESC;


SELECT
    Category,
    `Sub-Category`,
    ROUND(SUM(Sales),2) AS total_sales,
    ROUND(SUM(Profit),2) AS total_profit
FROM workspace.default.sample_superstore
GROUP BY Category, `Sub-Category`
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;


-- 06. PRODUCT PROFITABILITY RISK DETECTOR
SELECT
    `Product Name`,
    Category,
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(100 * SUM(Profit) / NULLIF(SUM(Sales), 0), 2) AS profit_margin,
    CASE
        WHEN SUM(Profit) < 0 THEN 'LOSS MAKING'
        WHEN SUM(Profit) / NULLIF(SUM(Sales), 0) < 0.05 THEN 'HIGH RISK'
        WHEN SUM(Profit) / NULLIF(SUM(Sales), 0) < 0.10 THEN 'MODERATE RISK'
        ELSE 'HEALTHY'
    END AS risk_status
FROM workspace.default.sample_superstore
GROUP BY `Product Name`, Category, `Sub-Category`
HAVING SUM(Sales) > 0
ORDER BY total_profit ASC;


-- 07. CUSTOMER SEGMENT PERFORMANCE
SELECT
    Segment,
    COUNT(DISTINCT `Customer ID`) AS customers,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Sales), 2) AS average_order_line_sales
FROM workspace.default.sample_superstore
GROUP BY Segment
ORDER BY total_sales DESC;


-- 08. TOP 10 PRODUCTS BY SALES
SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM workspace.default.sample_superstore
GROUP BY `Product Name`
ORDER BY total_sales DESC
LIMIT 10;


-- 09. BOTTOM 10 PRODUCTS BY PROFIT
SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM workspace.default.sample_superstore
GROUP BY `Product Name`
ORDER BY total_profit ASC
LIMIT 10;


-- 10. DISCOUNT IMPACT ANALYSIS
SELECT
    CASE
        WHEN Discount = 0 THEN 'No Discount'
        WHEN Discount <= 0.10 THEN '1-10%'
        WHEN Discount <= 0.20 THEN '11-20%'
        WHEN Discount <= 0.30 THEN '21-30%'
        ELSE 'Above 30%'
    END AS discount_band,
    COUNT(*) AS transactions,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Profit), 2) AS average_profit
FROM workspace.default.sample_superstore
GROUP BY 1
ORDER BY 1;


-- 11. REGIONAL PROFITABILITY
SELECT
    Region,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(100 * SUM(Profit) / NULLIF(SUM(Sales), 0), 2) AS profit_margin
FROM workspace.default.sample_superstore
GROUP BY Region
ORDER BY profit_margin ASC;


-- 12. SHIPPING MODE PERFORMANCE
SELECT
    `Ship Mode`,
    COUNT(*) AS order_lines,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit,
    ROUND(AVG(Discount), 3) AS average_discount
FROM workspace.default.sample_superstore
GROUP BY `Ship Mode`
ORDER BY total_profit DESC;


-- 13. CUSTOMER VALUE ANALYSIS
SELECT
    `Customer ID`,
    `Customer Name`,
    COUNT(DISTINCT `Order ID`) AS total_orders,
    ROUND(SUM(Sales), 2) AS total_sales,
    ROUND(SUM(Profit), 2) AS total_profit
FROM workspace.default.sample_superstore
GROUP BY `Customer ID`, `Customer Name`
ORDER BY total_sales DESC
LIMIT 20;
