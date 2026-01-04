{# {%- set my_list = ["apple", "banana", "cherry","dates", "elderberry"] -%}

{% for i in my_list %}
   {{ i }}
{% endfor %} #}






{%- set my_list = ["apple", "banana", "cherry","dates", "elderberry"] -%}

{% for i in my_list %}

   {% if i != "banana" %}
        {{ i }}
    {% else %}
        {# Skipping banana #}
     {% endif %}

{% endfor %}