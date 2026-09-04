SELECT
    CUSTOMER_ID AS customer_id,
    TRIM(FIRST_NAME) AS first_name,
    TRIM(LAST_NAME) AS last_name,
    LOWER(TRIM(EMAIL)) AS email,
    PHONE AS phone,
    INITCAP(CITY) AS city,
    INITCAP(STATE) AS state,
    INITCAP(COUNTRY) AS country,
    CREATED_AT AS created_at,
    UPDATED_AT AS updated_at

FROM {{ source('ecommerce', 'customers') }}