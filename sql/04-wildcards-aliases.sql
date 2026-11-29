-- Cell 1: Match two characters with underscores
-- Each underscore matches exactly one character.
-- Here two underscores stand for a two-character state code.
SELECT
job_id,
job_title,
job_location
FROM
job_postings_fact
WHERE
job_location LIKE 'Columbus, __'
ORDER BY job_id;

-- Cell 2: Match part of a title with percent signs
-- Percent can match zero, one, or many characters.
-- This searches the original title, not the cleaned role category.
SELECT
job_id,
job_title,
job_title_short,
job_location
FROM
job_postings_fact
WHERE
job_title LIKE '%Data Analyst%'
ORDER BY job_id;

-- Cell 3: Give the output columns aliases
-- AS changes the output heading; it does not rename the source column.
SELECT
job_id AS id,
job_title AS original_title,
job_title_short AS category,
job_location AS location,
job_via AS platform
FROM
job_postings_fact
WHERE
job_title LIKE '%Data Analyst%';

-- Cell 4: Combine title patterns
-- Lesson-style title filter: group the OR conditions first.
-- LIKE is case-sensitive here, so these patterns use title case.
SELECT
job_id AS id,
job_title AS title,
job_location AS location,
job_via AS platform
FROM
job_postings_fact
WHERE
(job_title LIKE '%Data%' OR job_title LIKE '%Software%')
  AND job_title LIKE '%Engineer%'
  AND NOT (job_title LIKE '%Senior%' OR job_title LIKE '%Sr%');
