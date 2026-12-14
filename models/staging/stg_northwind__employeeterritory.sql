with source as (
    select * 
    from {{ source('northwind', 'employeeterritory') }}

)

select
    EmployeeID::number(10,0) as employee_id,
    TerritoryID::varchar as territory_id
from source
