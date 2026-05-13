with trainers as (
    select * from {{ ref('stg_trainers') }}
),

session_stats as (
    select
        trainer_id,
        count(*)                            as total_sessions_delivered,
        count(distinct member_id)           as unique_members_trained,
        max(booking_date)                   as last_session_date
    from {{ ref('stg_bookings') }}
    where session_type = 'PT'
    group by trainer_id
),

package_revenue as (
    select
        trainer_id,
        sum(package_amount)                 as total_package_revenue,
        count(distinct member_id)           as total_pt_clients
    from {{ ref('stg_pt_packages') }}
    group by trainer_id
)

select
    t.trainer_id,
    t.full_name,
    t.club_id,
    t.certification_level,
    t.hire_date,
    coalesce(ss.total_sessions_delivered, 0)    as total_sessions_delivered,
    coalesce(ss.unique_members_trained, 0)      as unique_members_trained,
    ss.last_session_date,
    coalesce(pr.total_package_revenue, 0)       as total_package_revenue,
    coalesce(pr.total_pt_clients, 0)            as total_pt_clients
from trainers t
left join session_stats   ss on t.trainer_id = ss.trainer_id
left join package_revenue pr on t.trainer_id = pr.trainer_id
