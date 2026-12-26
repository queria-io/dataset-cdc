-- 割合は 0〜100 で、信頼区間の中に入る
select *
from {{ ref('local_health_prevalence_by_area') }}
where crude_prevalence_percent not between crude_prevalence_low_percent and crude_prevalence_high_percent
    or age_adjusted_prevalence_percent not between age_adjusted_prevalence_low_percent and age_adjusted_prevalence_high_percent
    or crude_prevalence_low_percent < 0
    or crude_prevalence_high_percent > 100
