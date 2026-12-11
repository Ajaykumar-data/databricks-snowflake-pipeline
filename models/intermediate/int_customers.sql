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

where CREATED_DATE > (select dateadd('days',-3,max(CREATED_DATE)) 
from {{ this }} 

{% endif %}