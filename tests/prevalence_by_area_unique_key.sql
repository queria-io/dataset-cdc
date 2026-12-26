-- 1 地域の 1 指標の 1 種類の割合が 2 行以上あると、mart で値が混ざる
select area_level, area_code, measure_id, prevalence_type
from {{ ref('stg_estimates') }}
group by all
having count(*) > 1 or count(distinct unit) filter (where unit != '%') > 0
