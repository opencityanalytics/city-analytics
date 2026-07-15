# City Analytics

**The state's dashboard shows you numbers. City Analytics tells you what they mean.**

Public-spending transparency for Michigan municipalities, starting with the City of Essexville.
Built on Michigan Dept. of Treasury F-65 filings and municipal audited financial statements.

## Repo layout

```
city-analytics/
├── warehouse/     # dbt project (DuckDB locally, BigQuery when we scale)
│   ├── models/
│   │   ├── staging/   # one model per raw source, typed & renamed only
│   │   ├── core/      # dims + the account-category crosswalk (the moat)
│   │   └── marts/     # tables the site renders directly
│   └── seeds/         # hand-entered pilot data + crosswalk CSVs
├── site/          # Evidence.dev static site (added in step 2)
└── docs/          # data-source notes, FOIA templates, council pitch
```

## Quickstart

```bash
pip install dbt-duckdb
cd warehouse
dbt seed && dbt build
```

## Data sources

1. Michigan Treasury F-65 Annual Local Unit Fiscal Reports (2017+, standardized)
2. Municipal audited financial statements (e.g. essexville.org)
3. Treasury Local Government Document Search (bulk, for scaling)

## Pilot scope

City of Essexville, MI — FY2020–FY2024, general fund first,
peer set: Bay City, Hampton Twp, Bangor Twp, Pinconning.
