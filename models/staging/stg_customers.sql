with source_customers as (
    select * from {{ source('ecommerce', 'raw_customers') }}
)

select
    id as customer_id,
    first_name,
    last_name,
    email,
    phone as phone_number,
    country,
    city,
    created_at
from source_customers
