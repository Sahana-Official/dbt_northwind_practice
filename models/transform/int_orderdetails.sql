with staged as (
    select *
     from {{ ref('stg_northwind__orderdetails') }}

)

select
    coalesce(order_id, -1) as order_id,
    coalesce(product_id, -1) as product_id,
    coalesce(unit_price, 0) as unit_price,
    coalesce(quantity, 0) as quantity,
    coalesce(discount, 0) as discount
from staged
