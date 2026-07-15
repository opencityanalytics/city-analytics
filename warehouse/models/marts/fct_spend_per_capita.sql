select
    f.municipality_id,
    m.municipality_name,
    m.county,
    f.fiscal_year,
    f.account_category_id,
    f.statement_side,
    f.amount_usd,
    round(f.amount_usd / nullif(m.population, 0), 2) as amount_per_capita_usd
from {{ ref('fct_spend_summary') }} f
join {{ ref('dim_municipality') }} m using (municipality_id)
