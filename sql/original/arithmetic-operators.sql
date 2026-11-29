-- Original saved MotherDuck cells; full course database required.

-- Cell 1
SELECT 11+2;

-- Cell 2
SELECT 11-2;

-- Cell 3
SELECT 11^2;

-- Cell 4
SELECT 11 % 2;

-- Cell 5
SELECT 11/2;

-- Cell 6
SELECT 11//2;

-- Cell 7
SELECT 11*2;

-- Cell 8
SELECT (222+78)/2;

-- Cell 9
SELECT 
job_id,
job_title_short,
salary_hour_avg - 5 AS salary_hour_min,
salary_hour_avg,
salary_hour_avg + 5 AS salary_hour_max,
FROM 
job_postings_fact
WHERE 
salary_hour_avg IS NOT NULL;

-- Cell 10
SELECT 
job_id,
job_title_short,
salary_hour_avg * .80 AS salary_hour_min,
salary_hour_avg,
salary_hour_avg * 1.2 AS salary_hour_max,
FROM 
job_postings_fact
WHERE 
salary_hour_avg IS NOT NULL;

-- Cell 11
SELECT 
job_id,
job_title_short,
salary_hour_avg,
salary_year_avg / (52*40) AS hourly_year_salary
FROM 
job_postings_fact
WHERE 
salary_year_avg IS NOT NULL OR  salary_hour_avg IS NOT NULL;

-- Cell 12
SELECT 
job_id,
job_title_short,
salary_year_avg 
FROM 
job_postings_fact
WHERE 
salary_year_avg IS NOT NULL
AND salary_year_avg % 1000 = 0;
