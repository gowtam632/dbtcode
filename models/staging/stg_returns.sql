SELECT
    RETURN_ID AS return_id,
    ORDER_ID AS order_id,
    ORDER_ITEM_ID AS order_item_id,
    RETURN_DATE AS return_date,
    RETURN_REASON AS return_reason,
    RETURN_QUANTITY AS return_quantity,
    REFUND_AMOUNT AS refund_amount,
    UPDATED_AT AS updated_at

FROM {{ source('ecommerce', 'returns') }}