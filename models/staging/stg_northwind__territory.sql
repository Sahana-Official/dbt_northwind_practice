with source as (
    select * 
    from {{ source('northwind', 'territory') }}

)

select
    TerritoryID::varchar as territory_id,
    TerritoryDescription::varchar as territory_description
from source
