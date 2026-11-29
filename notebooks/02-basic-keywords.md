# 1.2 Basic Keywords

## What I learned

I started by selecting everything, then reduced the output to the columns I wanted. After that I tried `DISTINCT`, `WHERE`, missing-value checks, comments, sorting and a smaller preview. Putting those pieces together helped me read a query from the selected columns down to the final limit.

## In MotherDuck

![My basic-keyword query and its ten returned rows in MotherDuck](../assets/screenshots/motherduck-basic-keywords.png)

My basic-keyword query and its ten returned rows in MotherDuck.

## My saved queries

These are the SQL cells from my **1.2 Basic Keywords** notebook, in their saved order. The [SQL file](../sql/02-basic-keywords.sql) keeps the same cell boundaries. English explanations sit outside the query so the column layout remains easy to read.

### 1. Preview the table

`*` asks for every column. This is an exploratory cell, so it can return a large result in the complete course database.

```sql
-- I learned to select columns, filter rows and sort a result.
-- LIMIT controls the preview size; it does not count the full table.
select * from job_postings_fact
```

### 2. Select two columns

`SELECT` chooses `job_id` and `job_location`; `FROM` chooses the input table.

```sql
SELECT
  job_id,
  job_location
FROM
  job_postings_fact
```

### 3. Limit the preview

`LIMIT 10` shows a smaller preview. I corrected a comma after the table name in this cell: LIMIT follows FROM without a comma.

```sql
-- LIMIT follows the table name without a comma.
SELECT
  job_id,
  job_location
FROM
  job_postings_fact
LIMIT 10
```

### 4. Try DISTINCT on two columns

`DISTINCT` applies to the combination of `job_title_short` and `job_title`, not just the first column.

```sql
SELECT DISTINCT
  job_title_short,
  job_title
FROM
  job_postings_fact
```

### 5. Filter a role

`WHERE` keeps rows whose cleaned role label equals Data Engineer. The trailing comma in this SELECT list is accepted by DuckDB.

```sql
SELECT
  job_title_short,
  job_title,
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer' ;
```

### 6. Filter a salary value

Equality keeps the rows whose recorded annual salary is exactly 100000. This is different from selecting a range.

```sql
SELECT
  job_title_short,
  job_title,
  salary_year_avg
FROM
  job_postings_fact
WHERE
  salary_year_avg = 100000 ;
```

### 7. Keep recorded salaries

`IS NOT NULL` keeps rows with a recorded annual salary. Missing does not mean zero.

```sql
SELECT
  job_title_short,
  job_title,
  salary_year_avg
FROM
  job_postings_fact
WHERE
  salary_year_avg IS NOT NULL;
```

### 8. Add a line comment

`--` starts a comment. It explains the query without changing which rows pass the filter.

```sql
SELECT
  job_title_short,
  job_title,
  salary_year_avg
FROM
  job_postings_fact
WHERE
  salary_year_avg IS NOT NULL;


  -- This is a comment
```

### 9. Try a block comment

`/* ... */` marks a block comment. The commented query is inactive; the following SELECT is the one that runs.

```sql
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
```

### 10. Sort salaries

`DESC` sorts from larger to smaller values. This cell does not filter a particular role.

```sql
SELECT
  job_title_short,
  job_location,
  job_via,
  salary_year_avg
FROM
  job_postings_fact
ORDER BY
  salary_year_avg DESC; --Normally ascending order but you can make descending
```

### 11. Combine the basic keywords

Here I select Data Engineer rows, sort their recorded salary values and keep ten results. The screenshot shows this exact saved query against the full historical course database. These values are SQL practice, not current salary advice.

```sql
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
```

### 12. Inspect the company table

This is a saved company-table preview from the database UI. It uses FROM-first syntax and does not join the company and posting tables.

```sql
from data_jobs.main.company_dim
select
	company_id,
	"name",
	link,
	link_google,
	thumbnail
limit 100
```

---

Source: my saved MotherDuck practice while following [Luke Barousse’s Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). The explanations were checked against the corresponding course transcript. The transcript and course slides are not redistributed.
