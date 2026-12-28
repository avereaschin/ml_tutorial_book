{{ config(materialized='incremental') }}

select
    current_timestamp as run_timestamp,
    'raw.customers' as table_name,
    'Uniqueness' as dq_dimension,
    'duplicate_customer_id' as check_name,
    count(*) - count(distinct customer_id) as failed_records,
    count(*) as total_records
from {{ source('raw', 'customers') }}

union all

select
    current_timestamp,
    'raw.customers',
    'Completeness',
    'missing_email',
    count(*) filter (where email is null),
    count(*)
from {{ source('raw', 'customers') }}

union all

select
    current_timestamp,
    'fct_sales',
    'Comprehensiveness',
    'orders_missing_customer_match',
    count(*) filter (where customer_name is null),
    count(*)
from {{ ref('fct_sales') }}

union all

select
    current_timestamp,
    'raw.customers',
    'Timeliness',
    'stale_records_over_48h',
    count(*) filter (where updated_at < current_timestamp - interval '48 hours'),
    count(*)
from {{ source('raw', 'customers') }}
