with members as (
    select * from {{ ref('stg_members') }}
),

contract_summary as (
    select
        member_id,
        min(start_date)                     as first_contract_date,
        max(end_date)                       as latest_expiry,
        count(*)                            as total_contracts,
        sum(total_amount)                   as lifetime_value
    from {{ ref('stg_contracts') }}
    group by member_id
),

booking_summary as (
    select
        member_id,
        count(*)                            as total_sessions,
        max(booking_date)                   as last_booking_date
    from {{ ref('stg_bookings') }}
    group by member_id
)

select
    m.member_id,
    m.full_name,
    m.email,
    m.phone,
    m.home_club_id,
    m.membership_status,
    m.join_date,
    m.created_at,
    cs.first_contract_date,
    cs.latest_expiry,
    cs.total_contracts,
    cs.lifetime_value,
    bs.total_sessions,
    bs.last_booking_date
from members m
left join contract_summary cs  on m.member_id = cs.member_id
left join booking_summary  bs  on m.member_id = bs.member_id
