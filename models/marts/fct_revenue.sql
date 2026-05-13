with contracts as (
    select * from {{ ref('stg_contracts') }}
),

revenue as (
    select
        date_trunc('month', created_at)     as month,
        club_id,
        contract_type,
        count(*)                            as contract_count,
        sum(total_amount)                   as gross_revenue,
        sum(case when state_code = 0
            then total_amount else 0 end)   as active_revenue
    from contracts
    group by 1, 2, 3
)

select * from revenue
