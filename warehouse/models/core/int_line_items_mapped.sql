-- Line items joined to the crosswalk; anything unmatched lands in 'unmapped'
-- so totals always reconcile and gaps are visible instead of silent.
with items as (
    select * from {{ ref('stg_f65__line_items') }}
),
xwalk as (
    select * from {{ ref('dim_account_category') }}
)
select
    i.municipality_id,
    i.fiscal_year,
    i.fund,
    i.is_budget,
    i.statement_side,
    coalesce(x.account_category_id, 'unmapped') as account_category_id,
    i.source_label,
    i.amount_usd
from items i
left join xwalk x
  on trim(lower(i.source_label)) = trim(lower(x.source_label))
 and i.statement_side = x.statement_side
