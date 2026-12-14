select
    customer_id :: varchar(10)  as CustomerID,
    company_name ::varchar(80)  as CompanyName,
    contact_name ::varchar(60)  as ContactName,
    contact_title::varchar(60)  as ContactTitle,
    address::varchar(120) as Address,
    city:: varchar(30)  as City,
    region:: varchar(30)  as Region,
    postal_code:: varchar(20)  as PostalCode,
    country:: varchar(30)  as Country,
    phone:: varchar(48)  as Phone,
    fax:: varchar(48)  as Fax
from {{ ref('int_customers') }}