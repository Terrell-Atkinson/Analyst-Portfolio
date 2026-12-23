SELECT
    "region",
    "product_category",
    SUM(revenue) AS total_revenue,
    SUM(quantity) AS total_quantity,
    COUNT(*) AS order_rows,
    ROUND(
        (SUM(revenue) * 100.0) / (SELECT SUM(revenue) FROM ecommerce_sales_analytics),
        2
    ) AS revenue_share_pct
FROM ecommerce_sales_analytics
GROUP BY "region", "product_category"
ORDER BY "region", total_revenue DESC;