with source as (
    select * 
    from {{ source('northwind', 'customers') }}
)

select
    nullif(trim(customerid), '')   :: varchar as customer_id,
    nullif(trim(companyname), '')  :: varchar as company_name,
    nullif(trim(contactname), '')  :: varchar as contact_name,
    nullif(trim(contacttitle), '') :: varchar as contact_title,
    nullif(trim(address), '')      :: varchar as address,
    nullif(trim(city), '')         :: varchar as city,
    nullif(trim(region), '')       :: varchar as region,
    nullif(trim(postalcode), '')   :: varchar as postal_code,
    nullif(trim(country), '')      :: varchar as country,
    nullif(trim(phone), '')        :: varchar as phone,
    nullif(trim(fax), '')          :: varchar as fax
from source