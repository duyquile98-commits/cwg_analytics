with packages as (
    select * from {{ ref('stg_pt_packages') }}
),

bookings as (
    select * from {{ ref('stg_bookings') }}
    where session_type = 'PT'
),

monthly_bookings as (
    select
        date_trunc('month', booking_date)   as month,
        trainer_id,
        club_id,
        count(*)                            as sessions_delivered
    from bookings
    group by 1, 2, 3
),

package_summary as (
    select
        date_trunc('month', purchase_date)  as month,
        trainer_id,
        club_id,
        sum(total_sessions)                 as sessions_sold,
        sum(used_sessions)                  as sessions_used,
        sum(remaining_sessions)             as sessions_remaining,
        count(distinct member_id)           as active_clients,
        sum(package_amount)                 as revenue
    from packages
    group by 1, 2, 3
)

select
    ps.month,
    ps.trainer_id,
    ps.club_id,
    ps.sessions_sold,
    ps.sessions_used,
    ps.sessions_remaining,
    ps.active_clients,
    ps.revenue,
    coalesce(mb.sessions_delivered, 0)      as sessions_delivered,
    round(
        ps.sessions_used::numeric
        / nullif(ps.sessions_sold, 0) * 100, 2
    )                                       as utilization_pct
from package_summary ps
left join monthly_bookings mb
    on  ps.month      = mb.month
    and ps.trainer_id = mb.trainer_id
    and ps.club_id    = mb.club_id
