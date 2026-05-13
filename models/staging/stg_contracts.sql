with source as (
    select * from {{ source('crm', 'SalesOrderBase') }}
),

renamed as (
    select
        SalesOrderId                        as contract_id,
        CustomerId                          as member_id,
        OrderNumber                         as contract_number,
        CreatedOn                           as created_at,
        vtv_StartDate                       as start_date,
        vtv_EndDate                         as end_date,
        TotalAmount                         as total_amount,
        vtv_ContractType                    as contract_type,
        vtv_ClubId                          as club_id,
        vtv_SalesRepId                      as sales_rep_id,
        StateCode                           as state_code
    from source
)

select * from renamed
