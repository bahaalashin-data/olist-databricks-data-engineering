with source_sellers as (

    select * from {{ source('olist', 'sellers') }}

),

renamed as (

    select
        nullif(trim(cast(seller_id as string)), '') as seller_id,
        nullif(trim(cast(seller_zip_code_prefix as string)), '') as zip_code_prefix,
        lower(nullif(trim(cast(seller_city as string)), '')) as city,
        upper(nullif(trim(cast(seller_state as string)), '')) as state
    from source_sellers

),

final as (

    select * from renamed

)

select * from final