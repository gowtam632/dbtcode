SELECT
    PAYMENT_ID AS payment_id,
    ORDER_ID AS order_id,
    PAYMENT_DATE AS payment_date,
    UPPER(PAYMENT_METHOD) AS payment_method,
    UPPER(PAYMENT_STATUS) AS payment_status,
    PAYMENT_AMOUNT AS payment_amount,
    UPDATED_AT AS updated_at

FROM {{ source('ecommerce', 'payments') }}