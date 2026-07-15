select
    municipality_id,
    treasury_unit_code,
    municipality_name,
    unit_type,
    county,
    cast(population as integer) as population
from {{ ref('seed_municipalities') }}
