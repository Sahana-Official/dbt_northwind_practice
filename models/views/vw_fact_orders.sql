select
    order_id::number(10,0) as OrderID,
    customer_id::varchar(10) as CustomerID,
    employee_id::number(10,0) as EmployeeID,
    order_date::timestamp_ntz as OrderDate,
    required_date::timestamp_ntz as RequiredDate,
    shipped_date::timestamp_ntz as ShippedDate,
    ship_via::number(10,0) as ShipVia,
    freight::number(19,4) as Freight,
    ship_name::varchar(80) as ShipName,
    ship_address::varchar(120) as ShipAddress,
    ship_city::varchar(30) as ShipCity,
    ship_region::varchar(30) as ShipRegion,
    ship_postal_code::varchar(20) as ShipPostalCode,
    ship_country::varchar(30) as ShipCountry
from {{ ref('int_orders') }}
