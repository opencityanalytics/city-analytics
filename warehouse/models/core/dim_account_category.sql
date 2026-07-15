-- The crosswalk: maps every raw source label / F-65 line code to one canonical hierarchy.
-- This table IS the product's moat. Edit the seed, never this model.
select
    account_category_id,
    f65_line_code,
    source_label,
    statement_side,
    level_1,
    level_2,
    level_3
from {{ ref('seed_account_crosswalk') }}
