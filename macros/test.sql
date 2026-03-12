{% macro random_macro()%}

{% set query %}
select
distinct 
token_address
from {{ ref('stg_token_transfers') }}
limit 10
{% endset %}

{% if execute %}

{% set results = run_query(query) %}

{% set results_list = results.columns[0].values() %}
{% else %}
{% set results_list = [] %}

{% endif %}

{{ log(results_list, info = True ) }}

{{ return(results_list) }}

{% endmacro %}