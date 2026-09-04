SELECT

    store_id,
    store_name,
    city,
    state,
    country,
    region,
    open_date

FROM {{ ref('stg_stores') }}