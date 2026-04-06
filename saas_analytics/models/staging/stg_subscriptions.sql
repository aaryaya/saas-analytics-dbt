{{ config(
       materialized='view',
       tags=['staging', 'subscriptions']
   ) }}

   with source_data as (
       select
           subscription_id,
           customer_id,
           plan_name,
           monthly_amount,
           start_date,
           end_date,
           is_active,
           current_timestamp() as _loaded_at
       from {{ source('raw_saas', 'subscriptions') }}
   )

   select
       subscription_id,
       customer_id,
       plan_name,
       monthly_amount,
       start_date,
       end_date,
       is_active,
       _loaded_at
   from source_data
   where subscription_id is not null
     and customer_id is not null
