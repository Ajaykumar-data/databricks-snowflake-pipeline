{% macro summary_customers_orders(source_table,target_table,key_col,amount_col) %}

   select coalesce(s.{{key_col}}, t.{{key_col}}) as customer_id,
          t.{{amount_col}} as order_amount,
          case when s.{{key_col}} is null then 'missing_in_source'
               when t.{{key_col}} is null then 'missing_in_target'
               when t.{{key_col}} != s.{{key_col}} then 'mismatch'
               else 'matched'
               end as recon_status
          from {{source_table}} s 
          full outer join {{target_table}} t 
          on s{{key_col}} = t.{{key_col}}
    
{% endmacro %}