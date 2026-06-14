-- Top 10 states by sales
SELECT
    state,
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit) * 100.0 / SUM(sales), 1) AS margin_pct
FROM retail_sales
GROUP BY state, region
ORDER BY total_sales DESC
LIMIT 10;
