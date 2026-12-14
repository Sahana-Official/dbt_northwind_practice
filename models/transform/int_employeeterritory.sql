with staged as (
    select *
     from {{ ref('stg_northwind__employeeterritory') }}

)

select
    coalesce(employee_id, -1) as employee_id,
    coalesce(territory_id, '-1') as territory_id
from staged
