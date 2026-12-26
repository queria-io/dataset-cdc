{# 配布元が答えた指標ごとの行数。取りこぼしの確認に使う #}

select *
from read_csv('data/counts/*.csv', all_varchar = true, filename = true)
