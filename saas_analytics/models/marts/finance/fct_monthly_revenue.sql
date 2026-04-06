{{ config(
       materialized='table',
       tags=['marts', 'finance'],
       schema='marts_finance'
   ) }}

   with monthly_metrics as (
       select * from {{ ref('int_monthly_metrics') }}
   ),

   with_growth as (
       select
           year,
           month,
           month_date,
           active_customers,
           total_subscriptions,
           monthly_recurring_revenue as mrr,
           churned_subscriptions,
           churn_rate_pct,
           -- Calculate MRR growth from previous month
           lag(monthly_recurring_revenue) over (order by month_date) as previous_mrr,
           round(
               100.0 * (
                   monthly_recurring_revenue - lag(monthly_recurring_revenue) over (order by month_date)
               ) / nullif(lag(monthly_recurring_revenue) over (order by month_date), 0),
               2
           ) as mrr_growth_pct
       from monthly_metrics
   )

   select
       year,
       month,
       month_date,
       active_customers,
       total_subscriptions,
       mrr,
       round(mrr / nullif(active_customers, 0), 2) as arpu,
       churned_subscriptions,
       churn_rate_pct,
       previous_mrr,
       mrr_growth_pct,
       current_timestamp() as _dbt_generated_at
   from with_growth
   order by month_date desc
