with source_orders as (
    select * from {{ source('ecommerce', 'raw_orders') }}
)

select
    id as order_id,
    customer_id,
    status as order_status,
    created_at
from source_orders
