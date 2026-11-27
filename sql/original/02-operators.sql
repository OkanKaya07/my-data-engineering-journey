-- Original cell 1
SELECT 
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
FROM 
  job_postings_fact
WHERE 
  job_location = 'Anywhere'
  

-- Original cell 2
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
  job_work_from_home = True

-- Original cell 3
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
  job_schedule_type = 'Contractor'

-- Original cell 4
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
  job_schedule_type != 'Contractor'

-- Original cell 5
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
  salary_year_avg <= 100000

-- Original cell 6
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
  AND  job_work_from_home = True

-- Original cell 7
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
  OR job_title_short = 'Senior Data Engineer'
  

-- Original cell 8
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
  AND job_work_from_home = FALSE)
  

-- Original cell 9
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

-- Original cell 10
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
  job_title_short IN ('Data Analyst' , 'Data Engineer' , 'Senior Data Engineer')

-- Original cell 11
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
  salary_year_avg DESC
