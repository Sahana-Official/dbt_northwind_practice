with source as (
    select *
     from {{ source('northwind', 'customercustomerdemo') }}
)

select
    CustomerID::varchar as customer_id,
    CustomerTypeID::varchar as customer_type_id
from source