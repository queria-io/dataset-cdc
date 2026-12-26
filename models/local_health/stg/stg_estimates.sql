{# 型を付け、地域の種類とコードをそろえる。郡のデータには全国の行（コード 59）が混ざっている #}

select
    case when locationid = '59' then 'nation' else split_part(filename, '/', -2) end as area_level,
    case when locationid = '59' then 'US' else locationid end as area_code,
    case when locationid = '59' then 'United States' else locationname end as area_name,
    countyname as county_name,
    measureid as measure_id,
    measure as name,
    short_question_text as short_name,
    category,
    data_value_unit as unit,
    datavaluetypeid as prevalence_type,
    year::integer as survey_year,
    data_value::double as prevalence,
    low_confidence_limit::double as prevalence_low,
    high_confidence_limit::double as prevalence_high,
    data_value_footnote as note,
    totalpopulation::bigint as population,
    totalpop18plus::bigint as adult_population
from {{ ref('raw_estimates') }}
