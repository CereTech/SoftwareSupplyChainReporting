{% macro package_match_key(ecosystem, package_name) -%}
case upper({{ ecosystem }})
    when 'NUGET' then lower(trim({{ package_name }}))
    when 'PYPI' then regexp_replace(lower(trim({{ package_name }})), '[-_.]+', '-', 'g')
    when 'CARGO' then replace(lower(trim({{ package_name }})), '_', '-')
    else trim({{ package_name }})
end
{%- endmacro %}
