select
    category_id::number(10,0) as CategoryID,
    category_name::varchar(30) as CategoryName,
    description::varchar as Description,
    picture::binary as Picture
from {{ ref('int_category') }}