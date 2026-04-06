{{ config(
       materialized='view',
       tags=['staging', 'invoices']
   ) }}

   with source_data as (
       select
           invoice_id,
           subscription_id,
           amount,
           invoice_date,
           due_date,
           paid_date,
           status,
           current_timestamp() as _loaded_at
       from {{ source('raw_saas', 'invoices') }}
   )

   select
       invoice_id,
       subscription_id,
       amount,
       invoice_date,
       due_date,
       paid_date,
       status,
       _loaded_at
   from source_data
   where invoice_id is not null
     and subscription_id is not null
