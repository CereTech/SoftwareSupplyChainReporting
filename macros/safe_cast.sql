{% macro safe_cast(expression, data_type) -%}
    {{ return(adapter.dispatch('safe_cast', 'software_supply_chain')(expression, data_type)) }}
{%- endmacro %}

{% macro default__safe_cast(expression, data_type) -%}
    try_cast({{ expression }} as {{ data_type }})
{%- endmacro %}

{% macro postgres__safe_cast(expression, data_type) -%}
    {%- set cleaned = "nullif(trim(cast(" ~ expression ~ " as text)), '')" -%}
    {%- set cast_type = 'double precision' if data_type == 'double' else data_type -%}
    {%- if data_type in ['integer', 'bigint'] -%}
        case when {{ cleaned }} ~ '^[+-]?[0-9]+$' then cast({{ cleaned }} as {{ data_type }}) end
    {%- elif data_type in ['double', 'double precision', 'float', 'numeric'] -%}
        case when {{ cleaned }} ~ '^[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?$' then cast({{ cleaned }} as {{ cast_type }}) end
    {%- elif data_type == 'boolean' -%}
        case when lower({{ cleaned }}) in ('true', 'false') then cast({{ cleaned }} as boolean) end
    {%- elif data_type in ['timestamp', 'timestamp without time zone'] -%}
        case when {{ cleaned }} ~ '^[0-9]{4}-[0-9]{2}-[0-9]{2}([T ][0-9]{2}:[0-9]{2}:[0-9]{2}([.][0-9]+)?Z?)?$' then cast({{ cleaned }} as timestamp) end
    {%- else -%}
        cast({{ cleaned }} as {{ data_type }})
    {%- endif -%}
{%- endmacro %}
