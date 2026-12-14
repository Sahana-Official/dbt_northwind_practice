select *
from {{ ref('vw_fact_orders') }}
