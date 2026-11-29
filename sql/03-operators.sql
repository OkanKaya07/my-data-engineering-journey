-- Cell 1: Filter a location
-- I practised comparisons and combined conditions with AND, OR and NOT.
-- I use parentheses to make the intended grouping clear.
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
FROM
  job_postings_fact
WHERE
  job_location = 'Anywhere';

-- Cell 2: Check the remote flag
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_work_from_home,
FROM
  job_postings_fact
WHERE
  job_work_from_home = True;

-- Cell 3: Keep contractor rows
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_schedule_type = 'Contractor';

-- Cell 4: Exclude contractor rows
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_schedule_type != 'Contractor';

-- Cell 5: Compare salary values
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  salary_year_avg <= 100000;

-- Cell 6: Combine conditions with AND
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
  AND  job_work_from_home = True;

-- Cell 7: Allow alternatives with OR
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
  OR job_title_short = 'Senior Data Engineer';

-- Cell 8: Negate a grouped condition
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE NOT
  (job_location = 'Anywhere'
  AND job_work_from_home = FALSE);

-- Cell 9: Use an inclusive range
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
FROM
  job_postings_fact
WHERE
  salary_year_avg BETWEEN  100000 AND 200000 --Inclusive
  --salary_year_avg > 100_000 AND salary_year_avg < 200_000
;

-- Cell 10: Use an IN list
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_title_short IN ('Data Analyst' , 'Data Engineer' , 'Senior Data Engineer');

-- Cell 11: Combine role, salary and location conditions
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
(
  (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN  75_000 AND 100_000)
  OR
  (job_title_short = 'Data Analyst' AND salary_year_avg BETWEEN  100_000 AND 125_000)
)
  AND
  (job_location IN ('Bentonville, AR' , 'San Diego, CA')
  OR
  job_work_from_home = TRUE)
ORDER BY
  salary_year_avg DESC;

-- Cell 12: Repeat the combined filter with a bounded preview
-- Role-specific salary ranges, with a city or remote condition.
SELECT
  job_id,
  job_title_short,
  job_location,
  salary_year_avg
FROM
  data_jobs.job_postings_fact
WHERE
(
  (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN 75000 AND 100000)
  OR
  (job_title_short = 'Data Analyst' AND salary_year_avg BETWEEN 100000 AND 125000)
)
AND
(
  job_location IN ('Bentonville, AR', 'San Diego, CA')
  OR job_work_from_home = TRUE
)
ORDER BY
  salary_year_avg DESC,
  job_id
LIMIT 20;
