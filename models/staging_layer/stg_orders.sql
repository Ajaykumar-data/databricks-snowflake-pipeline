{{
    config(
        materialized='view'
    )
}}

select * from {{ source('raw','ORDERS') }}