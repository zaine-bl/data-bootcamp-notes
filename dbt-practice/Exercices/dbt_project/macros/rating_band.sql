{% macro rating_band(rating_column) %}
    case
        when {{ rating_column }} is null then 'unknown'
        when {{ rating_column }} < 4.5 then 'low'
        when {{ rating_column }} <= 4.8 then 'medium'
        else 'high'
    end
{% endmacro %}