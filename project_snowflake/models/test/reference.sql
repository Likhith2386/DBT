{{ config(
    materialized='table',
    alias='reference',
    tags=['finance']
) }}

SELECT *
FROM {{ ref('employee_upper') }}