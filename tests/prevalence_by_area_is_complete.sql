-- 配布元が答えた行数と、取得した行数が指標ごとに一致する
with fetched as (
    select split_part(filename, '/', -2) as area_level, measureid, count(*) as fetched_rows
    from {{ ref('raw_estimates') }}
    group by all
), published as (
    select replace(split_part(filename, '/', -1), '.csv', '') as area_level, measureid, row_count::bigint as published_rows
    from {{ ref('raw_counts') }}
)

select *
from published
full join fetched using (area_level, measureid)
where published_rows is distinct from fetched_rows
