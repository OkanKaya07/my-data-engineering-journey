-- Cell 1: Addition
-- I used SELECT as a calculator before applying the operators to columns.
SELECT 11+2;

-- Cell 2: Subtraction
SELECT 11-2;

-- Cell 3: Power in DuckDB
SELECT 11^2;

-- Cell 4: Remainder
SELECT 11 % 2;

-- Cell 5: Division
SELECT 11/2;

-- Cell 6: Integer division
SELECT 11//2;

-- Cell 7: Multiplication
SELECT 11*2;

-- Cell 8: Parentheses and a midpoint
SELECT (222+78)/2;

-- Cell 9: Add and subtract a fixed amount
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

-- Cell 10: Multiply by a percentage
-- I used multiplication to practise a hypothetical 20% salary band.
-- These calculated bounds are not the original advertised salary range.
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

-- Cell 11: Convert annual salary with an assumption
SELECT
job_id,
job_title_short,
salary_hour_avg,
salary_year_avg / (52*40) AS hourly_year_salary
FROM
job_postings_fact
WHERE
salary_year_avg IS NOT NULL OR  salary_hour_avg IS NOT NULL;

-- Cell 12: Filter values divisible by one thousand
SELECT
job_id,
job_title_short,
salary_year_avg
FROM
job_postings_fact
WHERE
salary_year_avg IS NOT NULL
AND salary_year_avg % 1000 = 0;
