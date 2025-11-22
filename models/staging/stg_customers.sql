with raw as (
    select *
    from {{source("owais resources","RAW_CUSTOMERS")}}

),
final as (
    select id as CUSTOMER_ID,
    FIRST_NAME,
    LAST_NAME
    from raw
)
select *
from final

