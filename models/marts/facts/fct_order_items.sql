SELECT

    oi.order_item_id,
    oi.order_id,
    oi.product_id,

    oi.quantity,
    oi.unit_price,
    oi.discount_amount,

    oi.quantity * oi.unit_price AS gross_amount,

    (oi.quantity * oi.unit_price)
        - oi.discount_amount AS net_amount,

    oi.updated_at

FROM {{ ref('stg_order_items') }} oi