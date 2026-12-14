with staged as (
    select *
     from {{ ref('stg_northwind__products') }}

)

select
    coalesce(product_id, -1) as product_id,
    coalesce(product_name, 'N/A') as product_name,
    supplier_id,
    category_id,
    quantity_per_unit,
    unit_price,
    units_in_stock,
    units_on_order,
    reorder_level,
    coalesce(discontinued, false) as discontinued
from staged
