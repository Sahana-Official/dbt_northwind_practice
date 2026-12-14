select
    product_id::number(10,0) as ProductID,
    product_name::varchar(80) as ProductName,
    supplier_id::number(10,0) as SupplierID,
    category_id::number(10,0) as CategoryID,
    quantity_per_unit::varchar(40) as QuantityPerUnit,
    unit_price::number(19,4) as UnitPrice,
    units_in_stock::number(5,0) as UnitsInStock,
    units_on_order::number(5,0) as UnitsOnOrder,
    reorder_level::number(5,0) as ReorderLevel,
    discontinued::boolean as Discontinued
from {{ ref('int_products') }}
