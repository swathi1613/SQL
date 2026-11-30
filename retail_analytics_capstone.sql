-- Executing the Complete Corporate Audit using CTEs, Window Functions, and Cleansing Logic
WITH cleaned_transactions AS (
    SELECT
        order_id,
        EXTRACT(YEAR FROM order_date) AS fiscal_year,
        EXTRACT(QUARTER FROM order_date) AS fiscal_quarter,
        EXTRACT(MONTH FROM order_date) AS fiscal_month,
        customer_id,
        product_sku,
        units_sold,
        gross_revenue,
        TRIM(UPPER(shipping_city)) AS cleaned_city
    FROM capstone_sales_staging
),
product_profitability AS (
    SELECT
        t.order_id,
        t.fiscal_year,
        t.fiscal_quarter,
        t.fiscal_month,
        t.cleaned_city,
        p.product_name,
        p.category,
        t.units_sold,
        t.gross_revenue,
        (t.units_sold * p.unit_cost) AS cogs_total,
        (t.gross_revenue - (t.units_sold * p.unit_cost)) AS net_profit
    FROM cleaned_transactions t
    INNER JOIN capstone_products p
        ON t.product_sku = p.product_sku
)
SELECT
    category,
    product_name,
    SUM(gross_revenue) AS gross_revenue,
    RANK() OVER(
        PARTITION BY category
        ORDER BY SUM(gross_revenue) DESC
    ) AS category_rank
FROM product_profitability
GROUP BY category, product_name;