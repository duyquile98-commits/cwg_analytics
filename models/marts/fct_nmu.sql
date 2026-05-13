with members as (
    select * from {{ ref('stg_members') }}
),

contracts as (
    select * from {{ ref('stg_contracts') }}
),

nmu as (
    select
        date_trunc('month', c.start_date)   as month,
        c.club_id,
        c.contract_type,
        count(distinct c.member_id)         as new_members,
        sum(c.total_amount)                 as total_revenue,
        avg(c.total_amount)                 as avg_contract_value
    from contracts c
    inner join members m on c.member_id = m.member_id
    where c.contract_type in ('NEW', 'UPGRADE')
      and c.state_code = 0
    group by 1, 2, 3
)

select * from nmu
