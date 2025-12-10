with users as (
    select * from {{ ref('stg_users') }}
),
orders as (
    select * from {{ ref('stg_orders') }}
),
user_orders as (
    select
        user_id,
        min(order_date) as first_order_date,
        max(order_date) as most_recent_order_date,
        count(order_id) as number_of_orders
    from orders
    group by 1
)
select
    users.user_id,
    users.first_name,
    users.last_name,
    user_orders.first_order_date,
    user_orders.most_recent_order_date,
    coalesce(user_orders.number_of_orders, 0) as number_of_orders
from users
left join user_orders using (user_id)
