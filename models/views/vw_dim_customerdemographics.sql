select
    customer_type_id::number(10,0) as CustomerTypeID,
    customer_desc::varchar as CustomerDesc
from {{ ref('int_customerdemographics') }}