with source_payments as (
    select * from {{ source('ecommerce', 'raw_payments') }}
)

select
    id as payment_id,
    order_id,
    method as payment_method,
    status as payment_status,
    amount as amount_paid,
    created_at
from source_payments
