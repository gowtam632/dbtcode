SELECT
    PRODUCT_ID AS product_id,
    TRIM(PRODUCT_NAME) AS product_name,
    TRIM(CATEGORY) AS category,
    TRIM(SUB_CATEGORY) AS sub_category,
    TRIM(BRAND) AS brand,
    UNIT_PRICE AS unit_price,
    COST_PRICE AS cost_price,
    CREATED_AT AS created_at,
    UPDATED_AT AS updated_at

FROM {{ source('ecommerce', 'products') }}