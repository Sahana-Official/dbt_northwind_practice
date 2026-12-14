with staged as (
    select * 
    from {{ ref('stg_northwind__category') }}

)

select
    coalesce(category_id, -1) as category_id,
    coalesce(category_name, 'N/A') as category_name,
    description,
    picture
from staged