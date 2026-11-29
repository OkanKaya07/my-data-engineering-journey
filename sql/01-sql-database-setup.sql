-- Cell 1: Attach the course database
ATTACH 'md:_share/data_jobs/<COURSE_SHARE_ID>';

-- Cell 2: Inspect the table columns
-- I selected the course database and previewed the available columns.
-- This saved cell uses DuckDB's FROM-first syntax.
from data_jobs.main.job_postings_fact
select
	job_id,
	company_id,
	job_title_short,
	job_title,
	job_location,
	job_via,
	job_schedule_type,
	job_work_from_home,
	search_location,
	job_posted_date,
	job_no_degree_mention,
	job_health_insurance,
	job_country,
	salary_rate,
	salary_year_avg,
	salary_hour_avg
limit 100;
