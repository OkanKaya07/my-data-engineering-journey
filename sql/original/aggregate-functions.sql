-- Original saved MotherDuck cells; full course database required.

-- Cell 1
SELECT 
  COUNT(*)
FROM 
  job_postings_fact
WHERE 
  job_title_short = 'Data Engineer';

-- Cell 2
SELECT 
  COUNT(salary_year_avg)
FROM 
  job_postings_fact
WHERE 
  job_title_short = 'Data Engineer';

-- Cell 3
SELECT 
  COUNT(DISTINCT job_title_short)
FROM 
  job_postings_fact;

-- Cell 4
SELECT 
  SUM(salary_year_avg) / COUNT(salary_year_avg)
FROM 
  job_postings_fact;

-- Cell 5
SELECT 
  AVG(salary_year_avg),
  SUM(salary_year_avg) / COUNT(salary_year_avg)
FROM 
  job_postings_fact;

-- Cell 6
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

-- Cell 7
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

-- Cell 8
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

-- Cell 9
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
