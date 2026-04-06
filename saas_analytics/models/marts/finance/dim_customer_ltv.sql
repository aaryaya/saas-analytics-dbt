{{ config(
       materialized='table',
       tags=['marts', 'finance'],
       schema='marts_finance'
   ) }}

   with subscriptions as (
       select * from {{ ref('int_subscriptions_enriched') }}
   ),

   customers_ltv as (
       select
           customer_id,
           company_name,
           country,
           min(start_date) as first_subscription_date,
           max(end_date) as last_churn_date,
           count(distinct subscription_id) as total_subscriptions,
           sum(monthly_amount) as total_monthly_value,
           -- Simple LTV: Sum of all monthly amounts * average tenure
           round(
               sum(monthly_amount) * avg(subscription_days) / 30,
               2
           ) as estimated_ltv,
           -- Plan mix
           count(distinct case when plan_name = 'Starter' then subscription_id end) as starter_count,
           count(distinct case when plan_name = 'Pro' then subscription_id end) as pro_count,
           count(distinct case when plan_name = 'Enterprise' then subscription_id end) as enterprise_count
       from subscriptions
       group by customer_id, company_name, country
   )

   select
       customer_id,
       company_name,
       country,
       first_subscription_date,
       last_churn_date,
       total_subscriptions,
       total_monthly_value,
       estimated_ltv,
       starter_count,
       pro_count,
       enterprise_count,
       case
           when estimated_ltv >= 5000 then 'High Value'
           when estimated_ltv >= 1000 then 'Mid Value'
           else 'Low Value'
       end as customer_segment,
       current_timestamp() as _dbt_generated_at
   from customers_ltv
   order by estimated_ltv desc
