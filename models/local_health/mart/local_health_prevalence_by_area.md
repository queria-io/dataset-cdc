# 使うときの注意

## 地域を比べる

- 高齢者の多い地域では病気の割合が高くなります。年齢の構成が違う郡や市を比べるときは `age_adjusted_prevalence_percent` を使ってください。tract と郵便番号区域には、この値がありません
- 推計値には幅があります。信頼区間が重なる地域どうしは、差があるとは言い切れません
- 地域の年ごとの変化や、地域の施策の効果を測る目的には使えないと、[CDC が説明しています](https://www.cdc.gov/places/faqs/using-data/index.html)

## 値が無い地域

- 2023 年の調査を使う 35 指標には、ケンタッキー州とペンシルベニア州の値がありません。値の無い組み合わせは行がありません
- 社会的な困りごとの 7 指標（`EMOTIONSPT`・`FOODINSECU`・`FOODSTAMP`・`HOUSINSECU`・`LACKTRPT`・`LONELINESS`・`SHUTUTILITY`）は、39 州とワシントン D.C. だけにあります
- 人口 50 人未満の郡は割合が NULL です。理由は `note` にあります

## ほかの統計と結合する

`us_census` の各表と `area_level`・`area_code` で結合できます。郡ごとに、糖尿病の割合と世帯所得の中央値を並べる例です。

```sql
SELECT i.area_name, h.age_adjusted_prevalence_percent, i."B19013_001E" AS median_household_income
FROM cdc.local_health.prevalence_by_area h
JOIN us_census.acs.b19013 i USING (area_level, area_code)
WHERE h.measure_id = 'DIABETES' AND h.area_level = 'county'
ORDER BY h.age_adjusted_prevalence_percent DESC NULLS LAST
LIMIT 10;
```
