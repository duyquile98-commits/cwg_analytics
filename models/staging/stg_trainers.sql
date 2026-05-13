with source as (
    select * from {{ source('booking', 'trainers') }}
),

renamed as (
    select
        trainer_id,
        full_name,
        club_id,
        certification_level,
        hire_date,
        is_active,
        created_at
    from source
    where is_active = 1
)

select * from renamed
