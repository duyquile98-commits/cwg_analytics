with clubs as (
    select * from {{ ref('stg_clubs') }}
),

club_stats as (
    select
        club_id,
        count(distinct member_id)           as total_members,
        sum(total_amount)                   as total_revenue
    from {{ ref('stg_contracts') }}
    where state_code = 0
    group by club_id
),

trainer_count as (
    select
        club_id,
        count(*)                            as total_trainers
    from {{ ref('stg_trainers') }}
    group by club_id
)

select
    c.club_id,
    c.club_name,
    c.district,
    c.city,
    c.open_date,
    c.capacity,
    coalesce(cs.total_members, 0)           as total_members,
    coalesce(cs.total_revenue, 0)           as total_revenue,
    coalesce(tc.total_trainers, 0)          as total_trainers
from clubs c
left join club_stats    cs on c.club_id = cs.club_id
left join trainer_count tc on c.club_id = tc.club_id
