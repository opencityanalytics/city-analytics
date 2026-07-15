-- Fails if more than 1% of any municipality-year's dollars are unmapped.
-- This is the guardrail on crosswalk quality.
with totals as (
    select
        municipality_id,
        fiscal_year,
        sum(amount_usd) as total_usd,
        sum(case when account_category_id = 'unmapped' then amount_usd else 0 end) as unmapped_usd
    from {{ ref('int_line_items_mapped') }}
    where not is_budget
    group by 1, 2
)
select *
from totals
where unmapped_usd / nullif(total_usd, 0) > 0.01
