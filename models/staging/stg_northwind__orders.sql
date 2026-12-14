with source as (
    select * 
    from {{ source('northwind', 'orders') }}

)

select
    OrderID::number(10,0) as order_id,
    CustomerID::varchar as customer_id,
    EmployeeID::number(10,0) as employee_id,
    OrderDate::timestamp_ntz as order_date,
    RequiredDate::timestamp_ntz as required_date,
    ShippedDate::timestamp_ntz as shipped_date,
    ShipVia::number(10,0) as ship_via,
    Freight::number(19,4) as freight,
    ShipName::varchar as ship_name,
    ShipAddress::varchar as ship_address,
    ShipCity::varchar as ship_city,
    ShipRegion::varchar as ship_region,
    ShipPostalCode::varchar as ship_postal_code,
    ShipCountry::varchar as ship_country
from source
