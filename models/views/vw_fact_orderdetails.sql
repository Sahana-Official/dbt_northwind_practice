select
    order_id::number(10,0) as OrderID,
    product_id::number(10,0) as ProductID,
    unit_price::number(19,4) as UnitPrice,
    quantity::number(5,0) as Quantity,
    discount::float as Discount
from {{ ref('int_orderdetails') }}
