-- Cell 1: Count matching postings
-- I learned that COUNT(*) includes every matching row.
-- COUNT(salary_year_avg) only counts recorded annual salaries.
SELECT
  COUNT(*)
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer';

-- Cell 2: Count recorded annual salaries
SELECT
  COUNT(salary_year_avg)
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer';

-- Cell 3: Count distinct roles
SELECT
  COUNT(DISTINCT job_title_short)
FROM
  job_postings_fact;

-- Cell 4: Calculate a mean from SUM and COUNT
SELECT
  SUM(salary_year_avg) / COUNT(salary_year_avg)
FROM
  job_postings_fact;

-- Cell 5: Compare the manual mean with AVG
SELECT
  AVG(salary_year_avg),
  SUM(salary_year_avg) / COUNT(salary_year_avg)
FROM
  job_postings_fact;

-- Cell 6: Group by country and role
SELECT
  job_country,
  job_title_short,
  AVG(salary_year_avg) AS avg_salary
FROM
  job_postings_fact
GROUP BY
  job_country,
  job_title_short
ORDER BY
  avg_salary DESC;

-- Cell 7: Try GROUP BY ALL
SELECT
  job_country,
  job_title_short,
  MIN(salary_year_avg) AS min_salary,
  AVG(salary_year_avg) AS avg_salary,
  MAX(salary_year_avg) AS max_salary
FROM
  job_postings_fact
GROUP BY ALL
ORDER BY
  avg_salary DESC;

-- Cell 8: Compare average, median and maximum
SELECT
  job_title_short,
  AVG(salary_year_avg) AS avg_salary,
  MEDIAN(salary_year_avg) AS median_salary,
  MAX(salary_year_avg) AS max_salary
FROM
  job_postings_fact
GROUP BY
  job_title_short
ORDER BY
  avg_salary DESC;

-- Cell 9: Filter grouped results with HAVING
SELECT
  job_title_short,
  AVG(salary_year_avg) AS avg_salary,
  MEDIAN(salary_year_avg) AS median_salary,
  MAX(salary_year_avg) AS max_salary
FROM
  job_postings_fact
GROUP BY
  job_title_short
HAVING
  median_salary > 100_000
ORDER BY
  avg_salary DESC;
