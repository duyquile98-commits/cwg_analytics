# cwg_analytics

A dbt Core project modeling fitness club data for analytics and reporting.  
Built on real-world experience operating a multi-club fitness chain in Vietnam.

## Stack

- **dbt Core** 1.7+
- **PostgreSQL** 14+
- **Orchestration**: Apache Airflow
- **BI Layer**: Power BI / SSRS

## Project Structure

```
models/
├── staging/                  # Source-aligned, 1:1 with raw tables
│   ├── sources.yml
│   ├── stg_members.sql
│   ├── stg_contracts.sql
│   ├── stg_bookings.sql
│   ├── stg_clubs.sql
│   ├── stg_trainers.sql
│   └── stg_pt_packages.sql
└── marts/                    # Business-facing aggregated models
    ├── schema.yml
    ├── fct_nmu.sql
    ├── fct_revenue.sql
    ├── fct_pt_utilization.sql
    ├── fct_membership_status.sql
    ├── dim_member.sql
    ├── dim_club.sql
    └── dim_trainer.sql
```

## Data Lineage

```
sources (CRM + Booking DB)
    └── staging (views)
            ├── stg_members
            ├── stg_contracts
            ├── stg_bookings
            ├── stg_clubs
            ├── stg_trainers
            └── stg_pt_packages
                    └── marts (tables)
                            ├── fct_nmu
                            ├── fct_revenue
                            ├── fct_pt_utilization
                            ├── fct_membership_status
                            ├── dim_member
                            ├── dim_club
                            └── dim_trainer
```

## Key Business Metrics

| Metric | Model | Description |
|--------|-------|-------------|
| NMU | `fct_nmu` | New Member Units — new + upgrade contracts per month |
| PT Utilization | `fct_pt_utilization` | Session usage rate vs sessions sold |
| Membership Status | `fct_membership_status` | Active / Grace / Lapsed per member |
| Lifetime Value | `dim_member` | Total revenue per member across all contracts |
| Trainer Performance | `dim_trainer` | Sessions delivered, clients, revenue per trainer |

## Getting Started

```bash
pip install dbt-postgres
dbt deps
dbt run
dbt test
dbt docs generate && dbt docs serve
```
