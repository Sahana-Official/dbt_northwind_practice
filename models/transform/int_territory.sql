with staged as (
    select *
     from {{ ref('stg_northwind__territory') }}

)

select
    coalesce(territory_id, '-1') as territory_id,
    coalesce(territory_description, 'N/A') as territory_description
from staged
