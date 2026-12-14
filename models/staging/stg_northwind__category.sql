with source as (
    select * from {{ source('northwind', 'category') }}
)

select
    CategoryID::number(10,0) as category_id,
    CategoryName::varchar as category_name,
    Description::varchar as description,
    try_to_binary(regexp_replace(Picture, '^0x', ''), 'HEX') as picture
from source