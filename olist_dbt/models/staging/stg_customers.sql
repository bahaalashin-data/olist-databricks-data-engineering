with source_customers as (

    select * from {{ source('olist', 'customers') }}

),

renamed as (

    select
        nullif(trim(cast(customer_id as string)), '') as customer_id,
        nullif(trim(cast(customer_unique_id as string)), '') as customer_unique_id,
        nullif(trim(cast(customer_zip_code_prefix as string)), '') as zip_code_prefix,
        lower(nullif(trim(cast(customer_city as string)), '')) as city,
        upper(nullif(trim(cast(customer_state as string)), '')) as state
    from source_customers

),

final as (

    select * from renamed

)

select * from final