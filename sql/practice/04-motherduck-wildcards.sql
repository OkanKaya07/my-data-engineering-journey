-- Full course database in MotherDuck; each job preview is capped at 10 rows.

-- case-check
-- I checked case handling before searching job titles.
SELECT
  'Data Analyst' LIKE '%Analyst%' AS same_case,
  'Data Analyst' LIKE '%analyst%' AS different_case,
  'Data Analyst' ILIKE '%analyst%' AS ignore_case;

-- underscore
-- Each underscore matches exactly one character.
-- Here two underscores stand for a two-character state code.
SELECT job_id, job_title, job_location
FROM data_jobs.job_postings_fact
WHERE job_location LIKE 'Columbus, __'
ORDER BY job_id
LIMIT 10;

-- percent
-- Percent can match zero, one, or many characters.
-- This searches the original title, not the cleaned role category.
SELECT job_id, job_title, job_title_short, job_location
FROM data_jobs.job_postings_fact
WHERE job_title LIKE '%Data Analyst%'
ORDER BY job_id
LIMIT 10;

-- aliases
-- AS changes the output heading; it does not rename the source column.
SELECT j.job_id AS id,
       j.job_title AS original_title,
       j.job_title_short AS category,
       j.job_location AS location,
       j.job_via AS platform
FROM data_jobs.job_postings_fact AS j
WHERE j.job_title LIKE '%Data Analyst%'
ORDER BY j.job_id
LIMIT 10;

-- combined-like
-- Lesson-style title filter: group the OR conditions first.
-- LIKE is case-sensitive here, so these patterns use title case.
SELECT job_id AS id, job_title AS title,
       job_location AS location, job_via AS platform
FROM data_jobs.job_postings_fact
WHERE (job_title LIKE '%Data%' OR job_title LIKE '%Software%')
  AND job_title LIKE '%Engineer%'
  AND NOT (job_title LIKE '%Senior%' OR job_title LIKE '%Sr%')
ORDER BY job_id
LIMIT 10;

-- combined-ilike
-- Extra DuckDB check: ILIKE also handles different letter cases.
-- A title filter is only a first pass, not proof of entry-level eligibility.
SELECT job_id AS id, job_title AS title,
       job_location AS location, job_via AS platform
FROM data_jobs.job_postings_fact
WHERE (job_title ILIKE '%data%' OR job_title ILIKE '%software%')
  AND job_title ILIKE '%engineer%'
  AND NOT (job_title ILIKE '%senior%' OR job_title ILIKE '%sr%')
ORDER BY job_id
LIMIT 10;

-- Separate column-name example used in the screenshot.
SELECT j.job_id AS id, j.job_title AS original_title, j.job_location AS location, j.job_via AS platform FROM data_jobs.job_postings_fact AS j WHERE j.job_title LIKE '%Data Analyst%' ORDER BY j.job_id LIMIT 10;
