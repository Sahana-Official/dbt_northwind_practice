with staged as (

    select * 
    from {{ ref('stg_northwind__region') }}

)

select
    coalesce(region_id, -1) as region_id,
    coalesce(region_description, 'N/A') as region_description
from staged
