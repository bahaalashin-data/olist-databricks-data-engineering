with source_category_translation as (
    select * from {{ source('olist', 'product_category_name_translation') }}
),
renamed as(
    select
        lower(nullif(trim(cast(product_category_name as string)), '')) as product_category_name,
        lower(nullif(trim(cast(product_category_name_english as string)), '')) as product_category_name_english
    from source_category_translation
),
final as (
    select * from renamed
)
select * from final