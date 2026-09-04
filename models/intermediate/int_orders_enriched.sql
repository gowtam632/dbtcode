SELECT

    o.order_id,
    o.order_date,
    o.order_status,

    o.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.city,
    c.state,

    o.store_id,
    s.store_name,
    s.region,

    o.total_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,

    COALESCE(o.total_amount, 0)
        - COALESCE(o.discount_amount, 0)
        AS net_amount,

    o.updated_at

FROM {{ ref('stg_orders') }} o

LEFT JOIN {{ ref('stg_customers') }} c
    ON o.customer_id = c.customer_id

LEFT JOIN {{ ref('stg_stores') }} s
    ON o.store_id = s.store_id