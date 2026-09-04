SELECT
    ORDER_ITEM_ID AS order_item_id,
    ORDER_ID AS order_id,
    PRODUCT_ID AS product_id,
    QUANTITY AS quantity,
    UNIT_PRICE AS unit_price,
    DISCOUNT_AMOUNT AS discount_amount,
    UPDATED_AT AS updated_at

FROM {{ source('ecommerce', 'order_items') }}