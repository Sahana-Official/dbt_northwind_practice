with staged as (

    select *
     from {{ ref('stg_northwind__customerdemographics') }}

)

select
    coalesce(customer_type_id, -1) as customer_type_id,
    customer_desc
from staged