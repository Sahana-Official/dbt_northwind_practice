with source as (
    select * 
    from {{ source('northwind', 'products') }}

)

select
    ProductID::number(10,0) as product_id,
    ProductName::varchar as product_name,
    SupplierID::number(10,0) as supplier_id,
    CategoryID::number(10,0) as category_id,
    QuantityPerUnit::varchar as quantity_per_unit,
    UnitPrice::number(19,4) as unit_price,
    UnitsInStock::number(5,0) as units_in_stock,
    UnitsOnOrder::number(5,0) as units_on_order,
    ReorderLevel::number(5,0) as reorder_level,
    Discontinued::boolean as discontinued
from source
