WITH source AS (
  SELECT *
   FROM {{ source('jobs', 'raw_job_skills') }}
), 
    cleaned AS (
 SELECT job_id,
        TRIM(skill_keyword) AS skill_keyword,
        skill_id
 FROM source
)
SELECT  *
FROM cleaned;