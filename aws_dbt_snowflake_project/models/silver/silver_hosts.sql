{{config(materialized = 'incremental',unique_key = 'host_id')}}

select 
host_id,
replace(host_name, ' ', '_') as host_name,
is_superhost,
response_rate,
CASE
WHEN response_rate > 95 THEN 'very good'
WHEN response_rate > 85 THEN 'good'
WHEN response_rate > 75 THEN 'AVG tbh'
WHEN response_rate > 65 THEN 'bruhh whats that?'
ELSE 'poor'
END as host_responce_rate_review,
created_at
from {{ ref('bronze_hosts') }}
