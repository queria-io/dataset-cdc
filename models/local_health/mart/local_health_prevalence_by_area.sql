{# 地域×指標。粗い割合と年齢調整した割合を 1 行に並べる #}

{% set sources = {
    'nation': 'https://data.cdc.gov/d/swc5-untb',
    'county': 'https://data.cdc.gov/d/swc5-untb',
    'place': 'https://data.cdc.gov/d/eav7-hnsx',
    'tract': 'https://data.cdc.gov/d/cwsq-ngmh',
    'zip_code_area': 'https://data.cdc.gov/d/qnzd-25i4',
} %}

select
    measure_id,
    area_level,
    area_code,
    any_value(area_name) as area_name,
    -- 郵便番号区域は州をまたぐことがあり、コードに州が入っていない
    case when area_level in ('county', 'place', 'tract') then left(area_code, 2) end as state_code,
    case when area_level in ('county', 'tract') then left(area_code, 5) end as county_code,
    any_value(case area_level when 'county' then area_name when 'tract' then county_name end) as county_name,
    {% for type, name in [('CrdPrv', 'crude'), ('AgeAdjPrv', 'age_adjusted')] %}
    max(prevalence) filter (where prevalence_type = '{{ type }}') as {{ name }}_prevalence_percent,
    max(prevalence_low) filter (where prevalence_type = '{{ type }}') as {{ name }}_prevalence_low_percent,
    max(prevalence_high) filter (where prevalence_type = '{{ type }}') as {{ name }}_prevalence_high_percent,
    {% endfor %}
    any_value(population) as population,
    any_value(adult_population) as adult_population,
    any_value(survey_year) as survey_year,
    any_value(note) as note,
    case area_level
        {% for level, source_url in sources.items() %}
        when '{{ level }}' then '{{ source_url }}'
        {% endfor %}
    end as source_url
from {{ ref('stg_estimates') }}
group by measure_id, area_level, area_code
order by area_level, measure_id, area_code
