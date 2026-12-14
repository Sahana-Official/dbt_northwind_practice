with source as (
    select * 
    from {{ source('northwind', 'region') }}
)

select
    RegionID::number(10,0) as region_id,
    RegionDescription::varchar as region_description
from source
