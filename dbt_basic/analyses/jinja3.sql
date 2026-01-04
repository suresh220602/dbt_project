{# {% set initial_load = 0 %}
{% set upload_date = "2020-01-01" %}



select * from {{ ref('bronze_store') }}
where 
    {% if initial_load == 0 %}
        open_date >= '{{ upload_date }}'
    {% else %}
        1=1
    {% endif %} #}





{# {% set initial_load = 0 %}
{% set upload_date = "2020-01-01" %}



select store_sk,store_code,city,state_province



 from {{ ref('bronze_store') }}
where 
    {% if initial_load == 0 %}
        open_date >= '{{ upload_date }}'
    {% else %}
        1=1
    {% endif %} #}





{% set initial_load = 0 %}
{% set upload_date = "2020-01-01" %}
{% set col_list = ['store_sk', 'store_code', 'city', 'state_province'] %}



select 
    {% for col in col_list %}
        {{ col }} {% if not loop.last %},{% endif %}
    {% endfor %}



 from {{ ref('bronze_store') }}

where 
    {% if initial_load == 0 %}
        open_date >= '{{ upload_date }}'
    {% else %}
        1=1
    {% endif %}
    