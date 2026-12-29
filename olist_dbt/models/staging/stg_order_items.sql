with source_order_items as (

    select * from {{ source('olist', 'order_items') }}

),

renamed as (

    select
        nullif(trim(cast(order_id as string)), '') as order_id,
        cast(order_item_id as int) as order_item_id,
        nullif(trim(cast(product_id as string)), '') as product_id,
        nullif(trim(cast(seller_id as string)), '') as seller_id,
        cast(shipping_limit_date as timestamp) as shipping_limit_at,
        cast(cast(price as decimal(18, 2)) / 100.0 as decimal(12, 2)) as price_usd,
        cast(cast(freight_value as decimal(18, 2)) / 100.0 as decimal(12, 2)) as freight_value_usd
    from source_order_items

),

final as (

    select
        *,
        current_timestamp() as _loaded_at
    from renamed

)

select * from final