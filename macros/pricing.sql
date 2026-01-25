{% macro discount_amount(EXTENDEDPRICE,DISCOUNT_PERCENTAGE, scale=2) %}
    (-1* {{ EXTENDEDPRICE }} * {{DISCOUNT_PERCENTAGE}})::decimal(16, {{ scale }})
{% endmacro %}