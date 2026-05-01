with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

payments as (
    select * from {{ ref('stg_payments') }}
    where payment_status = 'success'
),

customer_orders as (
    select
        customer_id,
        min(created_at) as first_order_date,
        max(created_at) as most_recent_order_date,
        count(order_id) as total_order_count
    from orders
    group by 1
),

customer_payments as (
    select
        o.customer_id,
        sum(p.amount_paid) as total_amount_spent
    from payments p
    left join orders o on p.order_id = o.order_id
    group by 1
)

select
    c.customer_id,
    c.first_name,
    c.last_name,
    c.country,
    co.first_order_date,
    co.most_recent_order_date,
    co.total_order_count,
    -- CLTV: Başarılı ödemeler üzerinden müşterinin bıraktığı toplam para
    coalesce(cp.total_amount_spent, 0) as customer_lifetime_value
from customers c
left join customer_orders co on c.customer_id = co.customer_id
left join customer_payments cp on c.customer_id = cp.customer_id
