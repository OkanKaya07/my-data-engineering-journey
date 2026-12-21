-- 1.12 | SQL order of execution
-- My question: which companies posted more than 3,000 jobs in the US?
-- This is the historical course dataset, not today's job market.
-- Written order: SELECT, FROM/JOIN, WHERE, GROUP BY, HAVING, ORDER BY, LIMIT.
-- Logical order: FROM/JOIN -> WHERE -> GROUP BY -> HAVING -> SELECT
--                -> ORDER BY -> LIMIT.
-- The optimizer may use a different physical plan with the same meaning.

-- My first attempt mixed a company name with COUNT without grouping.
-- It raises a binder error because SQL cannot choose one name for all rows.
-- Kept as a commented learning example so the whole file can run safely:
-- SELECT cd.name AS company_name, COUNT(jpf.*) AS postings_count
-- FROM job_postings_fact AS jpf
-- LEFT JOIN company_dim AS cd ON jpf.company_id = cd.company_id;

-- Step 1: GROUP BY creates one group per company name.
-- COUNT(job_id) counts job records; job_id is non-null in this table.
-- LIMIT is only a preview here. Remove it to inspect all company groups.
SELECT
    cd.name AS company_name,
    COUNT(jpf.job_id) AS postings_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
GROUP BY cd.name
ORDER BY postings_count DESC, company_name
LIMIT 10;

-- Step 2: WHERE filters individual jobs before aggregation.
-- Only United States postings contribute to each company's count.
SELECT
    cd.name AS company_name,
    COUNT(jpf.job_id) AS postings_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
ORDER BY postings_count DESC, company_name
LIMIT 10;

-- Step 3: HAVING filters groups after COUNT has been calculated.
-- WHERE COUNT(...) > 3000 would be in the wrong logical stage.
SELECT
    cd.name AS company_name,
    COUNT(jpf.job_id) AS postings_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING COUNT(jpf.job_id) > 3000;

-- Step 4: ORDER BY ranks the surviving company groups.
-- A secondary sort on the name makes ties easier to compare.
SELECT
    cd.name AS company_name,
    COUNT(jpf.job_id) AS postings_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING COUNT(jpf.job_id) > 3000
ORDER BY postings_count DESC, company_name;

-- Step 5: LIMIT is applied after sorting: these are the top ten groups.
-- There may be fewer than ten if fewer companies pass HAVING.
-- This follows the lesson's grouping by name. Different company IDs with
-- the same name are combined; group by company_id too to separate entities.
SELECT
    cd.name AS company_name,
    COUNT(jpf.job_id) AS postings_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING COUNT(jpf.job_id) > 3000
ORDER BY postings_count DESC, company_name
LIMIT 10;

-- EXPLAIN shows the planned operators without executing this SELECT.
-- Read scan/filter, join, aggregation, group filter and TOP_N together.
-- A pushed-down filter is an optimization, not a change to SQL semantics.
EXPLAIN
SELECT
    cd.name AS company_name,
    COUNT(jpf.job_id) AS postings_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING COUNT(jpf.job_id) > 3000
ORDER BY postings_count DESC, company_name
LIMIT 10;

-- EXPLAIN ANALYZE really executes the query and adds measured timings
-- and row counts. Timings depend on caches, hardware and cloud conditions.
-- I only use it on the read-only SELECT below, not on data-changing SQL.
EXPLAIN ANALYZE
SELECT
    cd.name AS company_name,
    COUNT(jpf.job_id) AS postings_count
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
WHERE jpf.job_country = 'United States'
GROUP BY cd.name
HAVING COUNT(jpf.job_id) > 3000
ORDER BY postings_count DESC, company_name
LIMIT 10;
