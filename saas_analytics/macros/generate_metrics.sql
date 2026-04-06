-- Macro: Calculate churn rate percentage
{% macro calc_churn_rate(churned_count, total_count) %}
    round(
        100.0 * {{ churned_count }} / nullif({{ total_count }}, 0),
        2
    )
{% endmacro %}


-- Macro: Calculate growth rate year-over-year
{% macro calc_growth_rate(current_value, previous_value) %}
    round(
        100.0 * ({{ current_value }} - {{ previous_value }}) / nullif({{ previous_value }}, 0),
        2
    )
{% endmacro %}


-- Macro: Get days between two dates
{% macro calc_days_between(end_date, start_date) %}
    date_diff(
        coalesce({{ end_date }}, current_date()),
        {{ start_date }},
        day
    )
{% endmacro %}


-- Macro: Classify customer value
{% macro classify_customer_value(ltv) %}
    case
        when {{ ltv }} >= 5000 then 'High Value'
        when {{ ltv }} >= 1000 then 'Mid Value'
        else 'Low Value'
    end
{% endmacro %}