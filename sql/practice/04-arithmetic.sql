-- Basic calculations
-- A SELECT expression can run without a table. In DuckDB these integer inputs give 5.5 with `/` and 5 with `//`. The power operator returns 121.
SELECT
    11+2 AS addition,
    11-2 AS subtraction,
    11*2 AS multiplication,
    11/2 AS division,
    11//2 AS integer_division,
    11^2 AS power,
    11%2 AS remainder,
    (222+78)/2 AS midpoint;

-- Annual salary converted with an assumption
-- These are real rows from the historical extract. The result assumes 2,080 hours each year; it is not an observed hourly wage.
SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    salary_year_avg / (52*40) AS assumed_hourly_equivalent
FROM
    job_postings_fact
WHERE
    salary_year_avg IS NOT NULL
ORDER BY
    job_id
LIMIT
    10;

-- A remainder filter
-- Keep values divisible by 1,000. This uses arithmetic `%`, not the wildcard inside LIKE.
SELECT
    job_id,
    job_title_short,
    salary_year_avg
FROM
    job_postings_fact
WHERE
    salary_year_avg IS NOT NULL AND salary_year_avg % 1000 = 0
ORDER BY
    job_id;

-- Synthetic hourly scenarios
-- These three rows are invented solely to make the arithmetic inspectable. They are not job postings. The real extract lacks the hourly column; NULL stays missing and scenario bands do not recover advertised ranges.
SELECT
    example_id,
    hourly,
    hourly-5 AS lower_fixed,
    hourly+5 AS upper_fixed,
    hourly*0.80 AS lower_scenario,
    hourly*1.20 AS upper_scenario
FROM
    (VALUES (1, 25.0), (2, 40.0), (3, NULL)) AS illustrative_hourly(example_id,hourly)
ORDER BY
    example_id;
