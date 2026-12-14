with source as (
    select * 
    from {{ source('northwind', 'orderdetails') }}
)

select
    OrderID::number(10,0) as order_id,
    ProductID::number(10,0) as product_id,
    UnitPrice::number(19,4) as unit_price,
    Quantity::number(5,0) as quantity,
    Discount::float as discount
from source
