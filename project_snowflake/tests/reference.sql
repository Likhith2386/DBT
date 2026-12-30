SELECT *
FROM {{ ref('employee_upper') }} where salary>0