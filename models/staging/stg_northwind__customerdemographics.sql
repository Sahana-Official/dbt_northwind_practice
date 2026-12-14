with source as (
    select * 
    from {{ source('northwind', 'customerdemographics') }}
)
select
    CustomerTypeID::number(10,0) as customer_type_id,
    CustomerDesc::varchar as customer_desc
from source