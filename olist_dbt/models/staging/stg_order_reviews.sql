with source_order_reviews as (

    select * from {{ source('olist', 'order_reviews') }}

),

renamed as (

    select
        nullif(trim(cast(review_id as string)), '') as review_id,
        nullif(trim(cast(order_id as string)), '') as order_id,
        try_cast(review_score as int) as review_score,
        nullif(trim(cast(review_comment_title as string)), '') as review_comment_title,
        nullif(trim(cast(review_comment_message as string)), '') as review_comment_message,
        try_cast(review_creation_date as timestamp) as review_created_at,
        try_cast(review_answer_timestamp as timestamp) as review_answered_at
    from source_order_reviews

),

final as (

    select
        *,
        current_timestamp() as _loaded_at
    from renamed
    where review_id is not null
      and length(review_id) = 32
      and order_id is not null
      and length(order_id) = 32
      and review_score between 1 and 5    

)

select * from final