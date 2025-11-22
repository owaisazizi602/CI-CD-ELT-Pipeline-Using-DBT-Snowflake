with raw as (
    select *
    from {{source("owais resources","RAW_PAYMENTS")}}

),
final as (
    select id as PAYMENT_ID,
    ORDER_ID,
    PAYMENT_METHOD AS PAYMENT_MODE,
    AMOUNT
    from raw
)
select *
from final

