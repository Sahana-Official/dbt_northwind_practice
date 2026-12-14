with staged as (
    select * 
    from {{ ref('stg_northwind__customers') }}
)

select
    coalesce(customer_id, '-1') as customer_id,      
    coalesce(company_name, 'N/A') as company_name,    
    contact_name,
    contact_title,
    address,
    city,
    region,
    postal_code,
    country,
    phone,
    fax
from staged