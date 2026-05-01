with payments as (
    select * from {{ ref('stg_payments') }}
)

select
    payment_id,
    order_id,
    payment_method,
    payment_status,
    amount_paid,
    created_at as payment_date
from payments
-- Sadece başarılı olan ödemeleri analitik katmana alıyoruz
where payment_status = 'success'
