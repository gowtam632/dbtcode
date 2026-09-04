SELECT

    customer_id,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(total_amount) AS gross_revenue,

    SUM(discount_amount) AS total_discount,

    SUM(net_amount) AS net_revenue,

    MIN(order_date) AS first_order_date,

    MAX(order_date) AS last_order_date

FROM {{ ref('int_orders_enriched') }}

WHERE order_status != 'CANCELLED'

GROUP BY customer_id