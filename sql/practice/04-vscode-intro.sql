-- VS Code Intro: save a SQL file and run complete statements.
-- My first check does not need a database table.
SELECT 42 AS answer;

-- This table uses the bundled historical 500-row course extract.
-- Run sql/setup/04-local-sample.sql first when starting a fresh session.
SELECT
    job_id,
    job_title_short,
    job_location,
    job_via
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
ORDER BY job_id
LIMIT 5;

-- I kept the original column names above so I can read each result easily.
-- Saving a file does not run it: the editor and database are separate.
