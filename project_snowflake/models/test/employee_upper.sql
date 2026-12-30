{{ config(
    materialized='table',
    alias='Employees',
    tags=['finance']
) }}

SELECT
    EMPLOYEE_ID,
    upper(EMPLOYEE_NAME) as EMPLOYEE_NAME,
    lower(DEPARTMENT) as DEPARTMENT,
    SALARY
FROM EMPLOYEE
