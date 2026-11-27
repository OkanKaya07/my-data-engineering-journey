-- Location text
-- Original cell 1 checks a location label, not the Boolean work-from-home flag.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE job_location = 'Anywhere'
ORDER BY job_id
LIMIT 10;

-- Boolean remote flag
-- Original cell 2. This is a different condition from the Anywhere label.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE job_work_from_home = TRUE
ORDER BY job_id
LIMIT 10;

-- Equal schedule
-- Original cell 3 selects exactly this schedule label.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE job_schedule_type = 'Contractor'
ORDER BY job_id
LIMIT 10;

-- Not equal
-- Original cell 4. Null schedules also fail this WHERE condition because the comparison is unknown.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE job_schedule_type != 'Contractor'
ORDER BY job_id
LIMIT 10;

-- Salary ceiling
-- Original cell 5 includes exactly 100000; missing salaries do not pass.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE salary_year_avg <= 100000
ORDER BY job_id
LIMIT 10;

-- Both conditions
-- Original cell 6 requires both a title match and the remote flag.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer' AND job_work_from_home = TRUE
ORDER BY job_id
LIMIT 10;

-- Either title
-- Original cell 7 accepts either exact title.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE job_title_short = 'Data Engineer' OR job_title_short = 'Senior Data Engineer'
ORDER BY job_id
LIMIT 10;

-- Negate a combination
-- Original cell 8 negates a conjunction. It is not a synonym for remote-only.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE NOT (job_location = 'Anywhere' AND job_work_from_home = FALSE)
ORDER BY job_id
LIMIT 10;

-- Inclusive range
-- Original cell 9 includes both endpoints. Its strict-inequality comment was not equivalent.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE salary_year_avg BETWEEN 100000 AND 200000
ORDER BY job_id
LIMIT 10;

-- Membership
-- Original cell 10 is a compact set of allowed titles.
SELECT job_id, job_title_short, job_location, salary_year_avg,
       job_schedule_type, job_work_from_home
FROM job_postings_fact
WHERE job_title_short IN ('Data Analyst', 'Data Engineer', 'Senior Data Engineer')
ORDER BY job_id
LIMIT 10;

-- Combined filter
-- Original cell 11 combines two role-specific salary bands with a separate location-or-remote test. Read each parenthesised group independently. The offline extract can return zero rows; do not substitute the full-cloud result count.
SELECT job_id, job_title_short, job_location, salary_year_avg
FROM job_postings_fact
WHERE (
    (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN 75000 AND 100000)
    OR
    (job_title_short = 'Data Analyst' AND salary_year_avg BETWEEN 100000 AND 125000)
)
AND (job_location IN ('Bentonville, AR', 'San Diego, CA') OR job_work_from_home = TRUE)
ORDER BY salary_year_avg DESC, job_id
LIMIT 20;
