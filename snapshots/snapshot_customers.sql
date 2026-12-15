{% snapshot snp_customers %}
    {{ 
        config(
            target_schema='GRU_DBT_1',
            target_database='GRU',
            unique_key='CUSTOMER_ID',
            strategy='timestamp',
            updated_at='CREATED_DATE'
        ) 
    }}

    select * from {{ source('raw','CUSTOMERS') }}
{% endsnapshot %}