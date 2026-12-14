with staged as (
 select *
 from {{ref('stg_northwind__employee')}}
)

select
coalesce (employee_id, -1) as employee_id,
coalesce(last_name,'N/A') as last_name,
coalesce(first_name,'N/A') as first_name,
title, 
title_of_courtesy, 
birth_date, 
hire_date,
address, 
city,
region,
postal_code, 
country, 
home_phone, 
extension, 
photo, 
notes, 
reports_to, 
photo_path
from staged