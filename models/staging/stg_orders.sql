with raw as (
    select *
    from {{source("owais resources","RAW_ORDERS")}}

),
final as (
    select id as ORDER_ID,
    USER_ID as CUSTOMER_ID,
    ORDER_DATE,
    STATUS
    from raw
)
select *
from final

