-- Cell 1: Preview the table
-- I learned to select columns, filter rows and sort a result.
-- LIMIT controls the preview size; it does not count the full table.
select * from job_postings_fact;

-- Cell 2: Select two columns
SELECT
  job_id,
  job_location
FROM
  job_postings_fact;

-- Cell 3: Limit the preview
-- LIMIT follows the table name without a comma.
SELECT
  job_id,
  job_location
FROM
  job_postings_fact
LIMIT 10;

-- Cell 4: Try DISTINCT on two columns
SELECT DISTINCT
  job_title_short,
  job_title
FROM
  job_postings_fact;

-- Cell 5: Filter a role
SELECT
  job_title_short,
  job_title,
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer' ;

-- Cell 6: Filter a salary value
SELECT
  job_title_short,
  job_title,
  salary_year_avg
FROM
  job_postings_fact
WHERE
  salary_year_avg = 100000 ;

-- Cell 7: Keep recorded salaries
SELECT
  job_title_short,
  job_title,
  salary_year_avg
FROM
  job_postings_fact
WHERE
  salary_year_avg IS NOT NULL;

-- Cell 8: Add a line comment
SELECT
  job_title_short,
  job_title,
  salary_year_avg
FROM
  job_postings_fact
WHERE
  salary_year_avg IS NOT NULL;


  -- This is a comment

-- Cell 9: Try a block comment
/*
 SELECT
  job_title_short,
  job_title,
  salary_year_avg
FROM
  job_postings_fact
WHERE
  salary_year_avg IS NOT NULL;
  */


  SELECT
  job_title_short,
  job_title,
  salary_year_avg
FROM
  job_postings_fact
WHERE
  salary_year_avg IS NOT NULL;

-- Cell 10: Sort salaries
SELECT
  job_title_short,
  job_location,
  job_via,
  salary_year_avg
FROM
  job_postings_fact
ORDER BY
  salary_year_avg DESC; --Normally ascending order but you can make descending

-- Cell 11: Combine the basic keywords
SELECT
  job_title_short,
  job_location,
  job_via,
  salary_year_avg
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
ORDER BY
  salary_year_avg DESC
LIMIT 10;

-- Cell 12: Inspect the company table
from data_jobs.main.company_dim
select
	company_id,
	"name",
	link,
	link_google,
	thumbnail
limit 100;
