with members as (
    select * from {{ ref('stg_members') }}
),

contracts as (
    select * from {{ ref('stg_contracts') }}
),

latest_contract as (
    select distinct on (member_id)
        member_id,
        contract_id,
        contract_type,
        start_date,
        end_date,
        total_amount,
        club_id
    from contracts
    order by member_id, end_date desc
),

status as (
    select
        m.member_id,
        m.full_name,
        m.home_club_id,
        m.membership_status,
        lc.contract_type,
        lc.start_date,
        lc.end_date,
        lc.total_amount,
        case
            when lc.end_date >= current_date              then 'ACTIVE'
            when lc.end_date >= current_date - interval '30 days' then 'GRACE'
            else 'LAPSED'
        end                                             as derived_status,
        current_date - lc.end_date                     as days_since_expiry
    from members m
    left join latest_contract lc on m.member_id = lc.member_id
)

select * from status
