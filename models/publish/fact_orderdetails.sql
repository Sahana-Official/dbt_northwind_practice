select * 
from {{ ref('vw_fact_orderdetails') }}
