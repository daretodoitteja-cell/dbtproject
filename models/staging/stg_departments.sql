WITH source AS (
    SELECT * FROM {{ source('raw', 'raw_departments') }}
),

renamed AS (
    SELECT
        DEPARTMENT_ID     AS department_id,
        DEPARTMENT_NAME   AS department_name,
        LOCATION_ID       AS location_id
    FROM source
)

SELECT * FROM renamed