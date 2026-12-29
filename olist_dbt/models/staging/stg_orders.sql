with source_orders as (

    select * from {{ source('olist', 'orders') }}

),

renamed as (

    select
        nullif(trim(cast(order_id as string)), '') as order_id,
        nullif(trim(cast(customer_id as string)), '') as customer_id,
        lower(nullif(trim(cast(order_status as string)), '')) as order_status,
        cast(order_purchase_timestamp as timestamp) as order_purchase_at,
        cast(order_approved_at as timestamp) as order_approved_at,
        cast(order_delivered_carrier_date as timestamp) as delivered_to_carrier_at,
        cast(order_delivered_customer_date as timestamp) as delivered_to_customer_at,
        cast(order_estimated_delivery_date as timestamp) as estimated_delivery_at
    from source_orders

),

final as (

    select *,
        current_timestamp() as _loaded_at
    from renamed

)

select * from final