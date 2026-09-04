SELECT

    payment_id,
    order_id,
    payment_date,
    payment_method,
    payment_status,
    payment_amount,
    updated_at

FROM {{ ref('stg_payments') }}