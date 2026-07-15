-- One row per (municipality, fiscal_year, fund, source line). Typed & renamed only.
with source as (
    select * from {{ ref('seed_f65_essexville') }}
)
select
    municipality_id,
    cast(fiscal_year as integer)            as fiscal_year,
    lower(fund)                             as fund,
    trim(source_label)                      as source_label,
    lower(statement_side)                   as statement_side,   -- revenue | expenditure
    cast(amount_usd as decimal(18,2))       as amount_usd,
    cast(is_budget as boolean)              as is_budget          -- budget vs actual rows
from source
where amount_usd is not null
