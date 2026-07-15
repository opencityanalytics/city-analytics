-- Peer comparison is a filter on the canonical grain, not a rebuild.
select
    p.fiscal_year,
    p.account_category_id,
    p.statement_side,
    p.municipality_id,
    p.municipality_name,
    p.amount_per_capita_usd,
    round(avg(p.amount_per_capita_usd) over (
        partition by p.fiscal_year, p.account_category_id, p.statement_side
    ), 2) as peer_avg_per_capita_usd
from {{ ref('fct_spend_per_capita') }} p
