---
$schema: https://fdl.queria.io/schemas/table/v1.json
table: local_health.prevalence_by_area
title:
  ja: 米国の地域ごとの病気・生活習慣・健診などの割合
  en: Prevalence of health measures by area of the United States
description:
  ja: |-
    米国の地域ごとに、糖尿病・肥満・喫煙・健診などの 40 指標に当てはまる人の割合を並べた表です。1 行が 1 地域の 1 指標です。

    - measure_id と area_level をそれぞれ 1 つに絞ってから使ってください
    - 調査とモデルによる推計値です。地域の年ごとの変化や、施策の効果を測る目的には使えません
    - 2023 年の調査を使う 35 指標には、ケンタッキー州とペンシルベニア州の値がありません
  en: |-
    The percentage of people who meet each of 40 health measures, such as diabetes, obesity, smoking and checkups, for areas of the United States. One row is one measure for one area.

    - Filter both measure_id and area_level to one value before use
    - The values are modeled estimates. They do not support tracking changes at the local level over time or evaluating local programs
    - The 35 measures from the 2023 survey have no values for Kentucky and Pennsylvania
primary_key:
- measure_id
- area_level
- area_code
sources:
- places
columns:
- name: measure_id
  title:
    ja: 指標 ID
    en: Measure ID
  description:
    ja: measures の measure_id と同じ。例は DIABETES（糖尿病）
    en: Same as measure_id in measures. An example is DIABETES
  dimension: categorical
- name: area_level
  title:
    ja: 地域の種類
    en: Kind of area
  description:
    ja: nation は全国、county は郡、place は市や町、zip_code_area は郵便番号区域、tract は約 4,000 人の区画
    en: One of nation, county, place (cities and towns), zip_code_area (ZIP Code Tabulation Areas) and tract (about 4,000 people)
  dimension: categorical
- name: area_code
  title:
    ja: 地域コード
    en: Area code
  description:
    ja: 郡は 5 桁、市や町は 7 桁、tract は 11 桁の FIPS コード。郵便番号区域は 5 桁。全国は US。コネチカット州の郡は計画地域
    en: FIPS codes of 5 digits for counties, 7 for places and 11 for tracts, and 5 digits for ZIP Code Tabulation Areas. US for the nation. Counties in Connecticut are planning regions
- name: area_name
  title:
    ja: 地域名
    en: Area name
  description:
    ja: 英語。郡は County を付けない名前。tract と郵便番号区域はコードと同じ
    en: County names leave out the word County. Same as the code for tracts and ZIP Code Tabulation Areas
- name: state_code
  title:
    ja: 州コード
    en: State code
  description:
    ja: 2 桁の FIPS コード。全国と郵便番号区域は NULL
    en: 2-digit FIPS code. NULL for the nation and ZIP Code Tabulation Areas
- name: county_code
  title:
    ja: 郡コード
    en: County code
  description:
    ja: 5 桁の FIPS コード。郡と tract だけにある
    en: 5-digit FIPS code. Only for counties and tracts
- name: county_name
  title:
    ja: 郡名
    en: County name
  description:
    ja: 英語。郡と tract だけにある
    en: Only for counties and tracts
- name: crude_prevalence_percent
  title:
    ja: 割合
    en: Crude prevalence (%)
  description:
    ja: 18 歳以上の人のうち当てはまる人の割合。指標によって対象の年齢が違う
    en: Percentage of adults. Some measures cover other ages
- name: crude_prevalence_low_percent
  title:
    ja: 割合の信頼区間の下限
    en: Crude prevalence, lower 95% confidence limit (%)
  description:
    ja: 95% 信頼区間。単位は %
    en: Percent
- name: crude_prevalence_high_percent
  title:
    ja: 割合の信頼区間の上限
    en: Crude prevalence, upper 95% confidence limit (%)
  description:
    ja: 95% 信頼区間。単位は %
    en: Percent
- name: age_adjusted_prevalence_percent
  title:
    ja: 年齢調整した割合
    en: Age-adjusted prevalence (%)
  description:
    ja: 年齢の構成の違いを除いた割合。全国・郡・市や町だけにある
    en: Percentage after removing differences in age structure. Only for the nation, counties and places
- name: age_adjusted_prevalence_low_percent
  title:
    ja: 年齢調整した割合の信頼区間の下限
    en: Age-adjusted prevalence, lower 95% confidence limit (%)
  description:
    ja: 95% 信頼区間。単位は %
    en: Percent
- name: age_adjusted_prevalence_high_percent
  title:
    ja: 年齢調整した割合の信頼区間の上限
    en: Age-adjusted prevalence, upper 95% confidence limit (%)
  description:
    ja: 95% 信頼区間。単位は %
    en: Percent
- name: population
  title:
    ja: 総人口
    en: Population
  description:
    ja: 配布元が推計に付けている人口
    en: Population that the source gives with the estimate
- name: adult_population
  title:
    ja: 18 歳以上の人口
    en: Adult population
- name: survey_year
  title:
    ja: 調査の年
    en: Survey year
  description:
    ja: 推計に使った BRFSS の年
    en: Year of the BRFSS data used in the estimate
- name: note
  title:
    ja: 注記
    en: Note
  description:
    ja: 英語。値が無い理由や、全国の値に含む州の数
    en: Why a value is missing, or how many states the national value covers
- name: source_url
  title:
    ja: 出典 URL
    en: Source URL
  description:
    ja: この地域の種類のデータセットのページ
    en: Page of the source dataset for this kind of area
---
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
