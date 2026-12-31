{{ config(materialized='view') }}

-- Q2: which skills the top payers ask for — a mart built on a mart

WITH top_jobs AS (
    SELECT * FROM {{ ref('top_paying_jobs') }}
),

bridge AS (
    SELECT DISTINCT job_id, skill_id FROM {{ ref('bridge_job_skills') }}
),

skills AS (
    SELECT * FROM {{ ref('dim_skills') }}
)

SELECT
    skills.skill_id,
    skills.display_name,
    skills.category,
    COUNT(*) AS top_job_mentions
FROM top_jobs
INNER JOIN bridge USING (job_id)
INNER JOIN skills USING (skill_id)
GROUP BY skills.skill_id, skills.display_name, skills.category
ORDER BY top_job_mentions DESC