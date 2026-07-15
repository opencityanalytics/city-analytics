-- Budget vs actual by category — the accountability view.
with pivoted as (
    select
        municipality_id,
        fiscal_year,
        account_category_id,
        statement_side,
        sum(case when is_budget then amount_usd end)     as budget_usd,
        sum(case when not is_budget then amount_usd end) as actual_usd
    from {{ ref('int_line_items_mapped') }}
    group by 1, 2, 3, 4
)
select
    *,
    actual_usd - budget_usd                                    as variance_usd,
    round(100.0 * (actual_usd - budget_usd)
          / nullif(budget_usd, 0), 1)                          as variance_pct
from pivoted
