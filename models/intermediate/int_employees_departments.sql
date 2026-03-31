WITH employees AS (
    SELECT * FROM {{ ref('stg_employees') }}
),

departments AS (
    SELECT * FROM {{ ref('stg_departments') }}
),

joined AS (
    SELECT
        e.employee_id,
        e.full_name,
        e.email,
        e.hire_date,
        e.job_id,
        e.salary,
        d.department_name
    FROM employees e
    LEFT JOIN departments d
        ON e.department_id = d.department_id
)

SELECT * FROM joined