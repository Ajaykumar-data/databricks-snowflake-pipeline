{{
    config(
        materialized='view',
        transient='false'
    ) 
}}

with source as (
    select * 
    from {{ source('raw','CUSTOMERS') }}
)

select * from source