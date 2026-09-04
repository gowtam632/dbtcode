{% snapshot customer_snapshot %}

{{
    config(
        target_schema='SNAPSHOTS',
        unique_key='customer_id',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}

SELECT

    customer_id,
    first_name,
    last_name,
    email,
    phone,
    city,
    state,
    country,
    created_at,
    updated_at

FROM {{ ref('stg_customers') }}

{% endsnapshot %}