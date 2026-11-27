-- Original cell 1
select * from job_postings_fact

-- Original cell 2
SELECT 
  job_id,
  job_location
FROM 
  job_postings_fact

-- Original cell 3
SELECT 
  job_id,
  job_location
FROM 
  job_postings_fact,
LIMIT 10

-- Original cell 4
SELECT DISTINCT 
  job_title_short,
  job_title
FROM 
  job_postings_fact

-- Original cell 5
SELECT 
  job_title_short,
  job_title,
FROM 
  job_postings_fact
WHERE 
  job_title_short = 'Data Engineer' ;



-- Original cell 6
SELECT 
  job_title_short,
  job_title,
  salary_year_avg
FROM 
  job_postings_fact
WHERE 
  salary_year_avg = 100000 ;

-- Original cell 7
SELECT 
  job_title_short,
  job_title,
  salary_year_avg
FROM 
  job_postings_fact
WHERE 
  salary_year_avg IS NOT NULL;

-- Original cell 8
SELECT 
  job_title_short,
  job_title,
  salary_year_avg
FROM 
  job_postings_fact
WHERE 
  salary_year_avg IS NOT NULL;


  -- This is a comment

-- Original cell 9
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

-- Original cell 10
SELECT 
  job_title_short,
  job_location,
  job_via,
  salary_year_avg
FROM
  job_postings_fact
ORDER BY 
  salary_year_avg DESC; --Normally ascending order but you can make descending 

-- Original cell 11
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

-- Original cell 12
from data_jobs.main.company_dim
select
	company_id,
	"name",
	link,
	link_google,
	thumbnail
limit 100
