-- Screenshot query: run in MotherDuck against the full course database.
-- This is a 20-row preview, not the offline extract or a total match count.
-- Role-specific salary bands AND (selected cities OR remote).
SELECT job_id, job_title_short, job_location, salary_year_avg
FROM data_jobs.job_postings_fact
WHERE (
    (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN 75000 AND 100000)
    OR
    (job_title_short = 'Data Analyst' AND salary_year_avg BETWEEN 100000 AND 125000)
)
AND (job_location IN ('Bentonville, AR', 'San Diego, CA') OR job_work_from_home = TRUE)
ORDER BY salary_year_avg DESC, job_id
LIMIT 20;
