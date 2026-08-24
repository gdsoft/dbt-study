{% macro generate_alias_name(custom_alias_name, node) %}

    {% if custom_alias_name is not none %}

        {{ custom_alias_name }}

    {% elif node.fqn[1] == 'staging' %}

        {{ node.name | replace('stg_', '') }}

    {% else %}

        {{ node.name }}

    {% endif %}

{% endmacro %}