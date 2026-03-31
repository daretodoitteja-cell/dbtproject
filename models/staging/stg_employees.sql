WITH source AS (
    SELECT * FROM {{ source('raw', 'raw_employees') }}
),

renamed AS (
    SELECT
        EMPLOYEE_ID                          AS employee_id,
        FIRST_NAME || ' ' || LAST_NAME       AS full_name,
        EMAIL                                AS email,
        PHONE_NUMBER                         AS phone_number,
        CAST(HIRE_DATE AS DATE)              AS hire_date,
        JOB_ID                               AS job_id,
        SALARY                               AS salary,
        DEPARTMENT_ID                        AS department_id
    FROM source
)

SELECT * FROM renamed