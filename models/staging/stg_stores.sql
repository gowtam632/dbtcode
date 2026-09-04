SELECT
    STORE_ID AS store_id,
    STORE_NAME AS store_name,
    CITY AS city,
    STATE AS state,
    COUNTRY AS country,
    REGION AS region,
    OPEN_DATE AS open_date

FROM {{ source('ecommerce', 'stores') }}