-- Sales, profit, and margin by region (feeds the regional map/bar visual)
SELECT
    region,
    ROUND(SUM(sales), 2)  AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) * 100.0 / SUM(sales), 1) AS margin_pct
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;
