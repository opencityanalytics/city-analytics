# CLAUDE.md — context for Claude Code sessions

## What this project is
City Analytics: a public-spending transparency product for Michigan
municipalities. Pilot = City of Essexville, MI. Data = Michigan Treasury
F-65 filings + municipal audits. Output = static site (Evidence.dev)
generated from dbt marts.

## Architecture rules
- dbt project lives in `warehouse/`, targets DuckDB locally (file: `city_analytics.duckdb`).
- Three layers: staging -> core -> marts. Never let marts read raw/seed tables directly.
- Canonical grain everywhere: (municipality_id, fiscal_year, account_category_id).
- The account-category crosswalk (`seeds/seed_account_crosswalk.csv` ->
  `dim_account_category`) is the core IP. Changes to it require a test run
  proving totals still reconcile to source filings.
- All money columns are DECIMAL(18,2), column suffix `_usd`.
- Fiscal years are labeled by END year (FYE 2024-06-30 = fiscal_year 2024).

## Conventions
- staging models: `stg_<source>__<entity>.sql`
- dims: `dim_*`, facts: `fct_*`
- Every model gets a schema.yml entry with at least unique/not_null tests on its key.
- Prefer seeds over ingestion code until data entry is proven correct by hand.

## Don't
- Don't add a backend/API. The product is static output from marts.
- Don't invent account categories; map to the crosswalk or flag as 'unmapped'.
