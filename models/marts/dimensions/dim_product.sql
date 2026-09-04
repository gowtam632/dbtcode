SELECT

    product_id,
    product_name,
    category,
    sub_category,
    brand,
    unit_price,
    cost_price,

    unit_price - cost_price AS unit_margin,

    CASE
        WHEN unit_price - cost_price > 10000 THEN 'HIGH'
        WHEN unit_price - cost_price > 5000 THEN 'MEDIUM'
        ELSE 'LOW'
    END AS margin_category,

    created_at,
    updated_at

FROM {{ ref('stg_products') }}