# 米国の地域ごとの健康（CDC PLACES）

米国疾病予防管理センター（CDC）が公表する、米国の地域ごとの健康の推計値です。糖尿病・肥満・喫煙・健診・障害・孤独など 40 指標に当てはまる人の割合を、全国・郡・市や町・郵便番号区域・tract ごとに持ちます。

| テーブル | 内容 |
| --- | --- |
| `local_health.prevalence_by_area` | 地域と指標ごとの割合と 95% 信頼区間 |
| `local_health.measures` | 40 指標の一覧 |

## 読み方

- `measure_id` と `area_level` をそれぞれ 1 つに絞ってから使ってください
- 電話調査（BRFSS）とモデルによる推計値で、地域ごとに数えた実数ではありません。地域の年ごとの変化や、施策の効果を測る目的には使えません
- 年齢の構成が違う地域を比べるときは、年齢調整した割合（全国・郡・市や町だけ）を使ってください
- 2023 年の調査を使う 35 指標には、ケンタッキー州とペンシルベニア州の値がありません

## 使い方

糖尿病の割合が高い郡を、世帯所得の中央値と一緒に出す:

```sql
SELECT i.area_name, h.age_adjusted_prevalence_percent, i."B19013_001E" AS median_household_income
FROM cdc.local_health.prevalence_by_area h
JOIN us_census.acs.b19013 i USING (area_level, area_code)
WHERE h.measure_id = 'DIABETES' AND h.area_level = 'county'
ORDER BY h.age_adjusted_prevalence_percent DESC NULLS LAST
LIMIT 10;
```

## 出典と利用条件

- 出典: Centers for Disease Control and Prevention, [PLACES: Local Data for Better Health](https://www.cdc.gov/places/), 2025 release
- 配布元のページに Public Domain と書かれていて、自由に使えます（[data.cdc.gov](https://data.cdc.gov/d/cwsq-ngmh)）
- 推計値と信頼区間は公表された数値のままです。地域の種類とコードの列を加え、年齢調整の有無で分かれた行を 1 行に並べています
- このデータセットは CDC が作成・承認したものではありません

## ライセンス

このリポジトリのコードのライセンスは [MIT](LICENSE.md) です。データには適用されません。データの利用条件は、出典の説明を確認してください。
