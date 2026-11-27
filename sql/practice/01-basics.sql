-- Preview the table
-- Original cell 1 used SELECT *. This preview keeps all available columns but only ten ordered rows.
SELECT * FROM job_postings_fact ORDER BY job_id LIMIT 10;

-- Choose columns
-- Original cells 2–3 selected identifiers and locations. This version removes the trailing FROM comma and adds an order so the preview can be repeated.
SELECT job_id, job_location FROM job_postings_fact ORDER BY job_id LIMIT 10;

-- Distinct combinations
-- Original cell 4. DISTINCT acts on the title pair. The same short title can appear in several distinct pairs.
SELECT DISTINCT job_title_short, job_title FROM job_postings_fact ORDER BY job_title_short, job_title LIMIT 10;

-- Filter a job title
-- Original cell 5. WHERE retains only rows whose short title equals the specified text.
SELECT job_id, job_title_short, job_title FROM job_postings_fact WHERE job_title_short = 'Data Engineer' ORDER BY job_id LIMIT 10;

-- Exact salary
-- Original cell 6. Equality is exact; an empty result means no matching row in this extract, not in the complete course database.
SELECT job_id, job_title_short, salary_year_avg FROM job_postings_fact WHERE salary_year_avg = 100000 ORDER BY job_id LIMIT 10;

-- Known salaries and comments
-- Original cells 7–9 explored IS NOT NULL and SQL comments. Missing values are excluded deliberately; the comment records why.
-- Keep only recorded annual salaries for this preview.
SELECT job_id, job_title_short, salary_year_avg FROM job_postings_fact WHERE salary_year_avg IS NOT NULL ORDER BY job_id LIMIT 10;

-- Sort salaries
-- Original cell 10. DESC sorts highest first; NULLS LAST makes missing-value placement explicit. job_id breaks equal-salary ties.
SELECT job_id, job_title_short, job_location, salary_year_avg FROM job_postings_fact ORDER BY salary_year_avg DESC NULLS LAST, job_id LIMIT 10;

-- Combine the basics
-- Original cell 11. Filter Data Engineers, exclude missing salaries, sort, and keep up to ten. This extract can have fewer than ten matches.
SELECT job_id, job_title_short, job_location, salary_year_avg FROM job_postings_fact WHERE job_title_short = 'Data Engineer' AND salary_year_avg IS NOT NULL ORDER BY salary_year_avg DESC, job_id LIMIT 10;
