-- 1.10 | Data modelling and database metadata
-- My starting point: inspect the tables before deciding how to join them.
-- Database -> schema -> table -> column is the organisation hierarchy.
-- A primary key identifies a row; a foreign key refers to another table.
-- A conceptual relationship is not proof of an enforced FK constraint.
-- Use data_jobs as the current database in the DuckDB/MotherDuck session.

-- The fact table describes job postings. company_id links to company_dim.
-- LIMIT previews rows; without ORDER BY the particular rows are not fixed.
SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    company_id
FROM job_postings_fact
LIMIT 10;

-- Company attributes are stored separately instead of repeated for each job.
SELECT
    *
FROM company_dim
ORDER BY company_id
LIMIT 10;

-- My original name check: IN accepts either listed spelling.
-- This is exact text matching, not a fuzzy match or an automatic rename.
SELECT
    *
FROM company_dim
WHERE name IN ('Facebook', 'Meta');

-- One job can list many skills and one skill can appear in many jobs.
-- skills_job_dim is the bridge table that stores the job/skill pairs.
SELECT
    *
FROM skills_job_dim
ORDER BY job_id, skill_id
LIMIT 5;

-- skills_dim stores the readable skill name and its category/type.
SELECT
    *
FROM skills_dim
ORDER BY skill_id
LIMIT 5;

-- information_schema is the standard metadata interface.
-- This first query includes every visible catalog, not only data_jobs.
SELECT
    *
FROM information_schema.tables
ORDER BY table_catalog, table_schema, table_name;

-- Restrict metadata to the course database so other catalogs do not confuse me.
SELECT
    *
FROM information_schema.tables
WHERE table_catalog = 'data_jobs'
ORDER BY table_schema, table_name;

-- Inspect columns and types in their original table order.
-- ordinal_position avoids alphabetical sorting of the column names.
SELECT
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_catalog = 'data_jobs'
ORDER BY table_schema, table_name, ordinal_position;

-- Inspect declared constraints. An empty FK result does not mean that
-- company_id and skill_id have no useful relationship in the data model.
SELECT
    *
FROM information_schema.table_constraints
WHERE table_catalog = 'data_jobs'
ORDER BY table_schema, table_name, constraint_name;

-- DuckDB shortcuts: list tables, then include column/type details.
PRAGMA show_tables;
PRAGMA show_tables_expanded;

-- Inspect the fact table's structure, not its job records.
-- Newer CLI versions may render DESCRIBE as a compact schema diagram.
DESCRIBE job_postings_fact;

-- The same metadata as a normal six-column result, like the older course CLI.
SELECT
    *
FROM (DESCRIBE job_postings_fact);

-- Extra check: count the actual rows in the four course tables.
-- COUNT(*) is an exact count here; this is not a LIMIT preview.
SELECT 'job_postings_fact' AS table_name, COUNT(*) AS row_count
FROM job_postings_fact
UNION ALL
SELECT 'company_dim', COUNT(*) FROM company_dim
UNION ALL
SELECT 'skills_job_dim', COUNT(*) FROM skills_job_dim
UNION ALL
SELECT 'skills_dim', COUNT(*) FROM skills_dim;
