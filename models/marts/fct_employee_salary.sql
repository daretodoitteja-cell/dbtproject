WITH employees AS (
    SELECT * FROM {{ ref('int_employees_departments') }}
),

jobs AS (
    SELECT * FROM {{ ref('stg_jobs') }}
),

final AS (
    SELECT
        e.employee_id,
        e.full_name,
        e.department_name,
        e.salary,
        j.min_salary,
        j.max_salary,
        ROUND((e.salary - j.min_salary) /
            NULLIF(j.max_salary - j.min_salary, 0) * 100, 2)
                                AS salary_position_pct
    FROM employees e
    LEFT JOIN jobs j
        ON e.job_id = j.job_id
)

SELECT * FROM final