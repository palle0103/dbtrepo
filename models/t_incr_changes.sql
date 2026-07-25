{{
    config(
        materialized='incremental',
        unique_key='empno'
    )
}}
select * from {{ source('s1','employee') }}

{% if is_incremental() %}
where d_upd_date > (select max(d_upd_date)from {{thid}})
{%endif %}