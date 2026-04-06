{{ config(
       materialized='table',
       tags=['intermediate', 'subscriptions']
   ) }}

   with subscriptions as (
       select * from {{ ref('stg_subscriptions') }}
   ),

   customers as (
       select * from {{ ref('stg_customers') }}
   ),

   enriched as (
       select
           s.subscription_id,
           s.customer_id,
           c.company_name,
           c.country,
           s.plan_name,
           s.monthly_amount,
           s.start_date,
           s.end_date,
           s.is_active,
           -- Calculate subscription tenure
           date_diff(
               coalesce(s.end_date, current_date()),
               s.start_date,
               day
           ) as subscription_days,
           -- Determine subscription status
           case
               when s.is_active = true then 'Active'
               when s.end_date <= current_date() then 'Churned'
               else 'Unknown'
           end as subscription_status,
           s._loaded_at
       from subscriptions s
       left join customers c
           on s.customer_id = c.customer_id
   )

   select * from enriched
