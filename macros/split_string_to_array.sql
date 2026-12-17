{% macro split_string_to_array(expression, delimiter) -%}
    {{ return(adapter.dispatch('split_string_to_array', 'software_supply_chain')(expression, delimiter)) }}
{%- endmacro %}

{% macro default__split_string_to_array(expression, delimiter) -%}
    string_split({{ expression }}, {{ delimiter }})
{%- endmacro %}

{% macro postgres__split_string_to_array(expression, delimiter) -%}
    string_to_array({{ expression }}, {{ delimiter }})
{%- endmacro %}
