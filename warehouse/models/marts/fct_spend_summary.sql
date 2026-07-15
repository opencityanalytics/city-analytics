-- Canonical grain: (municipality_id, fiscal_year, account_category_id).
-- Actuals only; the site's trend and treemap views read this directly.
select
    municipality_id,
    fiscal_year,
    account_category_id,
    statement_side,
    sum(amount_usd) as amount_usd
from {{ ref('int_line_items_mapped') }}
where not is_budget
group by 1, 2, 3, 4
