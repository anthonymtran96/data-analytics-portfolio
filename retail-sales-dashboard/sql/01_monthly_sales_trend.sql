-- Monthly sales and profit trend (feeds the time-series visual)
SELECT
    strftime('%Y-%m', order_date) AS month,
    ROUND(SUM(sales), 2)  AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM retail_sales
GROUP BY month
ORDER BY month;
