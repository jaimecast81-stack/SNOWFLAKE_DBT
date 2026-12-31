{% macro function1(x) %}
CASE WHEN TO_TIMESTAMP({{x}}) < CURRENT_DATE THEN 'PAST'
ELSE 'FUTURE' END
{% endmacro %}

{% macro get_season(x) %}
CASE when MONTH(TO_TIMESTAMP({{x}})) in (12,1,2)
    THEN 'WINTER'
    WHEN MONTH(TO_TIMESTAMP({{x}})) in (3,4,5)
    THEN 'SPRING'
    WHEN MONTH(TO_TIMESTAMP({{x}})) in (5,6,7)
    THEN 'SUMMER'
    ELSE 'AUTUMN'
    END
{% endmacro%}

{% macro get_type_of_day(x) %}
    CASE WHEN DAYNAME(TO_TIMESTAMP({{x}})) in ('Sat', 'Sun')
    THEN 'WEEKEND'
    ELSE 'BUSINESS DAY'
    END
{% endmacro%}