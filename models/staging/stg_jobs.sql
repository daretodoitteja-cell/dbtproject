WITH source AS (
    SELECT * FROM {{ source('raw', 'raw_jobs') }}
),

renamed AS (
    SELECT
        JOB_ID        AS job_id,
        JOB_TITLE     AS job_title,
        MIN_SALARY    AS min_salary,
        MAX_SALARY    AS max_salary
    FROM source
)

SELECT * FROM renamed