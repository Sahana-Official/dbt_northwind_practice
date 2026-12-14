with source as(
 select *
 from {{source('northwind', 'employee')}}
)

select
employeeid::number(10,0) as employee_id,
lastname::varchar as last_name,
firstname::varchar as first_name,
title::varchar as title,
titleofcourtesy::varchar as title_of_courtesy,
birthdate::timestamp_ntz as birth_date,
hiredate::timestamp_ntz as hire_date,
address::varchar as address,
city::varchar as city,
region::varchar as region,
postalcode::varchar as postal_code,
country::varchar as country,
homephone::varchar as home_phone,
extension::varchar as extension,
try_to_binary(regexp_replace(photo, '^0x',''),'HEX') as photo,
notes::varchar as notes,
reportsto::number(10,0) as reports_to,
photopath::varchar as photo_path
from source