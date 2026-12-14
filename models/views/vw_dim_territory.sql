select
    territory_id::varchar(40) as TerritoryID,
    territory_description::varchar(100) as TerritoryDescription
from {{ ref('int_territory') }}
