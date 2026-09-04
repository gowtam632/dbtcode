SELECT

    c.customer_id,

    c.first_name,
    c.last_name,

    c.first_name || ' ' || c.last_name AS customer_name,

    c.email,
    c.phone,

    c.city,
    c.state,
    c.country,

    o.total_orders,
    o.gross_revenue,
    o.total_discount,
    o.net_revenue,

    o.first_order_date,
    o.last_order_date,

    CASE
        WHEN o.total_orders IS NULL THEN 'NEW'
        WHEN o.total_orders = 1 THEN 'ONE_TIME'
        WHEN o.total_orders BETWEEN 2 AND 5 THEN 'REPEAT'
        ELSE 'LOYAL'
    END AS customer_segment

FROM {{ ref('stg_customers') }} c

LEFT JOIN {{ ref('int_customer_orders') }} o
    ON c.customer_id = o.customer_id