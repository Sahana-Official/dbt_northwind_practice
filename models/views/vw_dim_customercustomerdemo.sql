select
    customer_id::varchar(10) as CustomerID,
    customer_type_id::varchar(20) as CustomerTypeID
from {{ref('int_customercustomerdemo') }}