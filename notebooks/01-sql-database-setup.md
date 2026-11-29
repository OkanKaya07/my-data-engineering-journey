# 1.1 SQL & Database Setup

## What I learned

I attached the course database in MotherDuck and inspected `job_postings_fact`. The useful first step was seeing which columns were actually available before writing filters. My saved preview selects 16 columns and limits the result to 100 rows.

## In MotherDuck

![My setup notebook: selected columns and the actual 100-row preview](../assets/screenshots/motherduck-setup.png)

My setup notebook: selected columns and the actual 100-row preview.

## My saved queries

These are the SQL cells from my **1.1 SQL & Database Setup** notebook, in their saved order. The [SQL file](../sql/01-sql-database-setup.sql) keeps the same cell boundaries. English explanations sit outside the query so the column layout remains easy to read.

The attachment share identifier is intentionally replaced with `<COURSE_SHARE_ID>` in the public copy. The empty scratch cell is omitted.

### 1. Attach the course database

This is the attachment command from my setup notebook. The course share identifier is replaced with a placeholder in this public copy. Use the current share supplied by the course; do not paste the placeholder literally.

```sql
ATTACH 'md:_share/data_jobs/<COURSE_SHARE_ID>';
```

### 2. Inspect the table columns

This saved preview uses DuckDB’s FROM-first syntax. `data_jobs.main.job_postings_fact` identifies the database, schema and table. Each selected column is on its own line. `LIMIT 100` caps the preview; without ORDER BY, it does not define a stable order.

```sql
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
limit 100
```

---

Source: my saved MotherDuck practice while following [Luke Barousse’s Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). The explanations were checked against the corresponding course transcript. The transcript and course slides are not redistributed.
