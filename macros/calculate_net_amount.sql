{% macro calculate_net_amount(gross_amount, discount_amount) %}

    COALESCE({{ gross_amount }}, 0)
    -
    COALESCE({{ discount_amount }}, 0)

{% endmacro %}