{{ config(schema='analytics') }}

with
    customers as (select * from {{ ref("stg_customers") }}),

    orders as (select * from {{ ref("stg_orders") }}),

    payments as (select * from {{ ref("stg_pyments") }}),

    customer_level_details as (

        select
            c.first_name, c.last_name, c.customer_id, min(o.order_date) as first_order
        from customers as c
        left join orders as o 
        on c.customer_id = o.customer_id
        group by c.first_name, c.last_name, c.customer_id
    ),

    payment_details as (

        select o.customer_id as customer_id_2, sum(p.amount) as amount
        from payments as p
        left join orders as o 
        on p.order_id = o.order_id
        group by o.customer_id

    ),
    final as (
        select cl.*, pd.*
        from customer_level_details as cl
        left join payment_details as pd 
        on cl.customer_id = pd.customer_id_2
    )
select *
from final
