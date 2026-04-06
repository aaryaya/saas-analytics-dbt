{{ config(
       materialized='table',
       tags=['intermediate', 'metrics']
) }}

with subscriptions as (
   select * from {{ ref('int_subscriptions_enriched') }}
),

monthly_subscriptions as (
    select
        extract(year from start_date) as year,
        extract(month from start_date) as month,
        date_trunc(start_date, month) as month_date,
        subscription_id,
        customer_id,
        monthly_amount,
        plan_name,
        start_date,
        end_date,
        is_active,
        subscription_status
    from subscriptions
),

monthly_metrics as (
    select
        year,
        month,
        month_date,
        count(distinct customer_id) as active_customers,
        count(distinct subscription_id) as total_subscriptions,
        sum(monthly_amount) as monthly_recurring_revenue,
        sum(case when subscription_status = 'Churned' then 1 else 0 end) as churned_subscriptions,
        round(
            100.0 * sum(case when subscription_status = 'Churned' then 1 else 0 end) 
            / nullif(count(distinct subscription_id), 0),
            2
        ) as churn_rate_pct
    from monthly_subscriptions
    group by year, month, month_date
)

select * from monthly_metrics
order by month_date desc