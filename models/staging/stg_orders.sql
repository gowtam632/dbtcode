SELECT
    ORDER_ID AS order_id,
    CUSTOMER_ID AS customer_id,
    STORE_ID AS store_id,
    ORDER_DATE AS order_date,
    UPPER(ORDER_STATUS) AS order_status,
    TOTAL_AMOUNT AS total_amount,
    DISCOUNT_AMOUNT AS discount_amount,
    TAX_AMOUNT AS tax_amount,
    SHIPPING_AMOUNT AS shipping_amount,
    UPDATED_AT AS updated_at

FROM {{ source('ecommerce', 'orders') }}