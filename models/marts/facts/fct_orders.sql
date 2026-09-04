{{ config(
    materialized='incremental',
    unique_key='order_id',
    incremental_strategy='merge'
) }}

SELECT

    order_id,
    customer_id,
    store_id,

    order_date,
    order_status,

    total_amount,
    discount_amount,
    tax_amount,
    shipping_amount,

    total_amount - discount_amount AS net_amount,

    updated_at

FROM {{ ref('stg_orders') }}

{% if is_incremental() %}

WHERE updated_at > (
    SELECT COALESCE(
        MAX(updated_at),
        '1900-01-01'::TIMESTAMP
    )
    FROM {{ this }}
)

{% endif %}