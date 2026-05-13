with source as (
    select * from {{ source('crm', 'ContactBase') }}
),

renamed as (
    select
        ContactId                           as member_id,
        FullName                            as full_name,
        EMailAddress1                       as email,
        MobilePhone                         as phone,
        CreatedOn                           as created_at,
        ModifiedOn                          as updated_at,
        vtv_MembershipStatus                as membership_status,
        vtv_HomeClub                        as home_club_id,
        vtv_JoinDate                        as join_date,
        StateCode                           as state_code
    from source
    where StateCode = 0
)

select * from renamed
