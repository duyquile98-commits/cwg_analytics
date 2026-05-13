with source as (
    select * from {{ source('booking', 'clubs') }}
),

renamed as (
    select
        club_id,
        club_name,
        district,
        city,
        open_date,
        capacity,
        is_active,
        created_at
    from source
    where is_active = 1
)

select * from renamed
