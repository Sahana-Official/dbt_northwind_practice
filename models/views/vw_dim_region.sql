select
    region_id::number(10,0) as RegionID,
    region_description::varchar(100) as RegionDescription
from {{ ref('int_region') }}
