WITH base AS (
    SELECT * FROM {{ ref('int_employees_departments') }}
),

jobs AS (
    SELECT * FROM {{ ref('stg_jobs') }}
),

final AS (
    SELECT
        b.employee_id,
        b.full_name,
        b.email,
        b.hire_date,
        b.department_name,
        j.job_title,
        j.min_salary,
        j.max_salary
    FROM base b
    LEFT JOIN jobs j
        ON b.job_id = j.job_id
)

SELECT * FROM final