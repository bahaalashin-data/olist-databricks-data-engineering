with source_geolocation as (

    select * from {{ source('olist', 'geolocation') }}

),

renamed as (

    select
        nullif(trim(cast(geolocation_zip_code_prefix as string)), '') as zip_code_prefix,
        cast(geolocation_lat as double) as latitude,
        cast(geolocation_lng as double) as longitude,
        lower(nullif(trim(cast(geolocation_city as string)), '')) as city,
        upper(nullif(trim(cast(geolocation_state as string)), '')) as state
    from source_geolocation

),

final as (

    select * from renamed

)

select * from final