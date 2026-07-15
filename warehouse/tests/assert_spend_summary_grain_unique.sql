-- Fails if the canonical grain is violated.
select municipality_id, fiscal_year, account_category_id, statement_side, count(*)
from {{ ref('fct_spend_summary') }}
group by 1, 2, 3, 4
having count(*) > 1
