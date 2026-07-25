{{
    config(
        materialized='ephemeral'
    )
}}
    SELECT
        order_id as order_id,
        customer_id as customer_id,
        order_date,
        status
    FROM {{ source('s1', 'orders') }}
