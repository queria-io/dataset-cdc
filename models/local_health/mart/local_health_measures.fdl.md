---
$schema: https://fdl.queria.io/schemas/table/v1.json
table: local_health.measures
title:
  ja: 健康の指標の一覧
  en: Health measures
description:
  ja: PLACES の 40 指標の一覧です。1 行が 1 指標です。measure_id で prevalence_by_area と結合できます。
  en: The 40 measures in PLACES. One row is one measure. Join prevalence_by_area on measure_id.
primary_key:
- measure_id
sources:
- places
columns:
- name: measure_id
  title:
    ja: 指標 ID
    en: Measure ID
  description:
    ja: 配布元の略称。例は DIABETES（糖尿病）
    en: The source's short code. An example is DIABETES
  dimension: categorical
- name: name
  title:
    ja: 指標の名前
    en: Name
  description:
    ja: 英語。対象の年齢や性別も書かれている
    en: Includes the ages or sex that the measure covers
- name: short_name
  title:
    ja: 短い名前
    en: Short name
  description:
    ja: 英語
    en: English
- name: category
  title:
    ja: 分野
    en: Category
  description:
    ja: 英語。例は Health Outcomes（病気）
    en: An example is Health Outcomes
  dimension: categorical
- name: survey_year
  title:
    ja: 調査の年
    en: Survey year
  description:
    ja: 推計に使った BRFSS の年。5 指標は 2022 年、ほかは 2023 年
    en: 'Year of the BRFSS data used in the estimate: 2022 for five measures and 2023 for the others'
- name: source_url
  title:
    ja: 出典 URL
    en: Source URL
  description:
    ja: CDC の指標の定義のページ
    en: CDC page that defines the measures
---
# 指標の意味

値は、どれも当てはまる人の割合です。

## 病気

- `ARTHRITIS`: 関節炎
- `BPHIGH`: 高血圧
- `CANCER`: がん（皮膚がんを除く。悪性黒色腫は含む）
- `CASTHMA`: ぜんそく
- `CHD`: 冠動脈疾患
- `COPD`: 慢性閉塞性肺疾患
- `DEPRESSION`: うつ病
- `DIABETES`: 糖尿病
- `HIGHCHOL`: 高コレステロール
- `OBESITY`: 肥満
- `STROKE`: 脳卒中
- `TEETHLOST`: 歯をすべて失った人（65 歳以上）

## 生活習慣

- `BINGE`: 一度に大量の飲酒
- `CSMOKING`: 喫煙
- `LPA`: 余暇の運動なし
- `SLEEP`: 睡眠不足

## 健診と医療

- `ACCESS2`: 健康保険なし（18〜64 歳）
- `BPMED`: 高血圧の薬の服用
- `CHECKUP`: 1 年以内の健診
- `CHOLSCREEN`: コレステロール検査
- `COLON_SCREEN`: 大腸がん検診
- `DENTAL`: 1 年以内の歯科受診
- `MAMMOUSE`: 乳がん検診

## 健康状態

- `GHLTH`: 健康状態が良くない
- `MHLTH`: 心の不調が続く
- `PHLTH`: 体の不調が続く

## 障害

- `DISABILITY`: いずれかの障害
- `COGNITION`: 認知
- `HEARING`: 聴覚
- `INDEPLIVE`: 自立した生活
- `MOBILITY`: 移動
- `SELFCARE`: 身の回りのこと
- `VISION`: 視覚

## 社会的な困りごと

- `EMOTIONSPT`: 支えになる人がいない
- `FOODINSECU`: 食料不安
- `FOODSTAMP`: 食料費の補助の受給
- `HOUSINSECU`: 住居の不安
- `LACKTRPT`: 移動手段がない
- `LONELINESS`: 孤独
- `SHUTUTILITY`: 電気・ガス・水道の停止の通告
