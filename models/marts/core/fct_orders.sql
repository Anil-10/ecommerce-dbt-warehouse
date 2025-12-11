with orders as (
    select * from {{ ref('stg_orders') }}
)
select
    order_id,
    user_id,
    amount,
    status,
    order_date
from orders
