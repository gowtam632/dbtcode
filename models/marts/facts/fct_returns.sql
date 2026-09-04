SELECT

    return_id,
    order_id,
    order_item_id,
    return_date,
    return_reason,
    return_quantity,
    refund_amount,
    updated_at

FROM {{ ref('stg_returns') }}