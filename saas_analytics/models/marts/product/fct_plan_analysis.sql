{{ config(
       materialized='table',
       tags=['marts', 'product'],
       schema='marts_product'
   ) }}

   with subscriptions as (
       select * from {{ ref('int_subscriptions_enriched') }}
   ),

   plan_analysis as (
       select
           plan_name,
           subscription_status,
           count(distinct subscription_id) as subscription_count,
           count(distinct customer_id) as customer_count,
           sum(monthly_amount) as total_monthly_amount,
           round(avg(monthly_amount), 2) as avg_monthly_amount,
           round(avg(subscription_days), 0) as avg_subscription_days,
           min(start_date) as earliest_subscription,
           max(start_date) as latest_subscription
       from subscriptions
       group by plan_name, subscription_status
   )

   select
       plan_name,
       subscription_status,
       subscription_count,
       customer_count,
       total_monthly_amount,
       avg_monthly_amount,
       avg_subscription_days,
       earliest_subscription,
       latest_subscription,
       round(
           100.0 * subscription_count / sum(subscription_count) over (partition by plan_name),
           2
       ) as status_distribution_pct,
       current_timestamp() as _dbt_generated_at
   from plan_analysis
   order by plan_name, subscription_status
