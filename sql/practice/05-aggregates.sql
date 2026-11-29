-- Count rows and recorded salaries
-- COUNT(*) includes every row. COUNT(column) skips NULL; DISTINCT counts different non-null roles. These are offline counts, not the full MotherDuck totals.
SELECT
    COUNT(*) AS postings,
    COUNT(salary_year_avg) AS annual_salary_count,
    COUNT(DISTINCT job_title_short) AS distinct_roles
FROM
    job_postings_fact;

-- My Data Engineer filter
-- The same filter is used in my original notebook. Expect different counts because only 500 rows are bundled here.
SELECT
    COUNT(*) AS postings,
    COUNT(salary_year_avg) AS annual_salary_count
FROM
    job_postings_fact
WHERE
    job_title_short='Data Engineer';

-- Check the average denominator
-- Both means should agree. Using COUNT(*) in the denominator would treat the missing salaries as if they contributed zero. The sum is not a payroll estimate.
SELECT
    SUM(salary_year_avg) AS sum_recorded_values,
    COUNT(salary_year_avg) AS salary_count,
    AVG(salary_year_avg) AS mean_salary,
    SUM(salary_year_avg)/NULLIF(COUNT(salary_year_avg),0) AS mean_from_sum
FROM
    job_postings_fact;

-- Summarise each role
-- One result row now represents a role. Include group sizes so a summary based on very few salary observations is visible. No conclusion about the wider market is supported.
SELECT
    job_title_short,
    COUNT(*) AS postings,
    COUNT(salary_year_avg) AS salary_count,
    MIN(salary_year_avg) AS min_salary,
    AVG(salary_year_avg) AS mean_salary,
    MEDIAN(salary_year_avg) AS median_salary,
    MAX(salary_year_avg) AS max_salary
FROM
    job_postings_fact
GROUP BY
    job_title_short
ORDER BY
    mean_salary DESC NULLS LAST,
    job_title_short;

-- Filter group summaries
-- HAVING filters groups after aggregation. WHERE filters individual input rows. This uses the aggregate expression instead of depending on a HAVING alias extension.
SELECT
    job_title_short,
    COUNT(salary_year_avg) AS salary_count,
    AVG(salary_year_avg) AS mean_salary,
    MEDIAN(salary_year_avg) AS median_salary
FROM
    job_postings_fact
GROUP BY
    job_title_short
HAVING
    MEDIAN(salary_year_avg)>100000
ORDER BY
    mean_salary DESC,
    job_title_short;

-- Synthetic mean versus median
-- This invented five-value example has a median of 100,000 and a mean of 136,000. The large last value changes the mean more than the median. These are not course-data salaries.
SELECT
    AVG(value) AS mean_value,
    MEDIAN(value) AS median_value
FROM
    (VALUES (80000), (90000), (100000), (110000), (300000)) AS illustrative_values(value);
