with source_products as (

    select * from {{ source('olist', 'products') }}

),

renamed as (

    select
        nullif(trim(cast(product_id as string)), '') as product_id,
        lower(nullif(trim(cast(product_category_name as string)), '')) as product_category_name,
        cast(product_name_lenght as int) as product_name_length,
        cast(product_description_lenght as int) as product_description_length,
        cast(product_photos_qty as int) as product_photos_qty,
        cast(product_weight_g as decimal(12, 2)) as product_weight_g,
        cast(product_length_cm as decimal(12, 2)) as product_length_cm,
        cast(product_height_cm as decimal(12, 2)) as product_height_cm,
        cast(product_width_cm as decimal(12, 2)) as product_width_cm
    from source_products

),

final as (

    select * from renamed

)

select * from final