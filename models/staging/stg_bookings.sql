with source as (
    select * from {{ source('booking', 'bookings') }}
),

renamed as (
    select
        booking_id,
        member_id,
        trainer_id,
        club_id,
        booking_date,
        session_type,
        status,
        created_at
    from source
    where status != 'CANCELLED'
)

select * from renamed
