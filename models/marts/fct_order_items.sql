with order_items as (
    select * from {{ ref('stg_order_items') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
)

select
    oi.order_item_id,
    oi.order_id,
    o.customer_id,
    oi.product_id,
    oi.quantity,
    oi.price,
    -- Satır bazlı toplam tutarı dinamik hesaplıyoruz
    (oi.quantity * oi.price) as item_total_amount,
    o.created_at as order_date
from order_items oi
left join orders o on oi.order_id = o.order_id
