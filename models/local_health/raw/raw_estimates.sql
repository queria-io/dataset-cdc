{# 地域の種類と指標ごとの CSV。1 行が 1 地域の 1 指標の 1 種類の割合。取得したままの形 #}

select *
from read_csv('data/estimates/*/*.csv', all_varchar = true, union_by_name = true, filename = true)
