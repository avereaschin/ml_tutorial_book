with orders as (
    select * from {{ ref('orders') }}
),
items as (
    select * from {{ ref('order_items') }}
),
products as (
    select * from {{ ref('products') }}
),
customers as (
    select * from {{ ref('customers') }}
),
payments as (
    select * from {{ ref('payments') }}
)

select
    o.order_id,
    o.order_timestamp,
    o.order_status,
    c.customer_id,
    c.full_name as customer_name,
    c.country,
    c.loyalty_tier,
    p.product_name,
    p.category,
    i.quantity,
    (i.quantity * p.unit_price) as gross_revenue,
    coalesce(pay.payment_status, 'missing_payment') as payment_status
from orders o
left join customers c on o.customer_id = c.customer_id
left join items i on o.order_id = i.order_id
left join products p on i.product_id = p.product_id
left join payments pay on o.order_id = pay.order_id
