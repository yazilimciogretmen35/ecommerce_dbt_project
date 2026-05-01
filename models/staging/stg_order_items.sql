with source_order_items as (
    select * from {{ source('ecommerce', 'raw_order_items') }}
)

select
    id as order_item_id,
    order_id,
    product_id,
    quantity,
    price
from source_order_items
