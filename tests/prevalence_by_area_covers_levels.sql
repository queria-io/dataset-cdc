-- 5 種類の地域がそろい、どの種類にも 40 指標がある
select levels.area_level, count(distinct measure_id) as measures
from (values ('nation'), ('county'), ('place'), ('tract'), ('zip_code_area')) as levels (area_level)
left join {{ ref('local_health_prevalence_by_area') }} using (area_level)
group by all
having count(distinct measure_id) != 40
