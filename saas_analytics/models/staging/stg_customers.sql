{{ config(
       materialized='view',
       tags=['staging', 'customers']
   ) }}

   with source_data as (
       select
           customer_id,
           company_name,
           signup_date,
           country,
           current_timestamp() as _loaded_at
       from {{ source('raw_saas', 'customers') }}
   )

   select
       customer_id,
       company_name,
       signup_date,
       country,
       _loaded_at
   from source_data
   where customer_id is not null
