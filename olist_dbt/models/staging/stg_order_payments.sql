with source_order_payments as (

    select * from {{ source('olist', 'order_payments') }}

),

renamed as (

    select
        nullif(trim(cast(order_id as string)), '') as order_id,
        cast(payment_sequential as int) as payment_sequential,
        lower(nullif(trim(cast(payment_type as string)), '')) as payment_type,
        cast(payment_installments as int) as payment_installments,
        cast(cast(payment_value as decimal(18, 2)) / 100.0 as decimal(12, 2)) as payment_value_usd
    from source_order_payments

),

final as (

    select *,
        current_timestamp() as _loaded_at
    from renamed

)

select * from final