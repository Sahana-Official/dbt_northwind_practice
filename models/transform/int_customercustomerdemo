with staged as (
    select * 
    from {{ ref('stg_northwind__customercustomerdemo') }}

)

select
    coalesce(customer_id, '-1') as customer_id,
    customer_type_id
from staged