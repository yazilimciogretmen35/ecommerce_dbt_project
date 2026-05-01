-- dbt test logic: This test queries for rows that should NOT exist.
-- We are searching for any successful payments with zero or negative amounts.
select
    payment_id,
    amount_paid
from {{ ref('fct_payments') }}
where amount_paid <= 0
