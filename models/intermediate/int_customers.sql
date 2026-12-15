{{
    config(
        materialized='incremental',
        unique_key='customer_id',
        incremental_strategy='merge'
    )
}}

select * 
from {{ ref('stg_customers') }}

{% if is_incremental() %}

where CREATED_DATE > (select dateadd(day,-10,max(CREATED_DATE)) 
from {{ this }} )

{% endif %}

qualify row_number() over(partition by customer_id
order by created_date desc) = 1