{# 指標の一覧。1 行が 1 指標 #}

select distinct
    measure_id,
    name,
    short_name,
    category,
    survey_year,
    'https://www.cdc.gov/places/measure-definitions/index.html' as source_url
from {{ ref('stg_estimates') }}
order by category, measure_id
