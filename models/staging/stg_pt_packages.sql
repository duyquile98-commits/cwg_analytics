with source as (
    select * from {{ source('booking', 'pt_packages') }}
),

renamed as (
    select
        package_id,
        member_id,
        trainer_id,
        club_id,
        total_sessions,
        used_sessions,
        total_sessions - used_sessions      as remaining_sessions,
        purchase_date,
        expiry_date,
        package_amount,
        status
    from source
)

select * from renamed
