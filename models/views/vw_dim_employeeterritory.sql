select
    employee_id::number(10,0) as EmployeeID,
    territory_id::varchar(40) as TerritoryID
from {{ ref('int_employeeterritory') }}
