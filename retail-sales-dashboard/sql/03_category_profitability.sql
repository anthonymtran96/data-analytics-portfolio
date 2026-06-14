-- Category & sub-category profitability (surfaces the Furniture low-margin insight)
SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2)  AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) * 100.0 / SUM(sales), 1) AS margin_pct,
    ROUND(AVG(discount) * 100, 1) AS avg_discount_pct
FROM retail_sales
GROUP BY category, sub_category
ORDER BY total_sales DESC;
