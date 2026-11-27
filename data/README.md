# Course-data extract

`job_postings_sample.csv` contains 500 rows and eight columns exported from Luke Barousse's shared `data_jobs.job_postings_fact` course database in MotherDuck on **2026-11-27**. The export was executed in MotherDuck and saved through its CSV export menu. Rows were selected in ascending `job_id` order, not randomly.

```sql
SELECT job_id, job_title_short, job_title, job_location, job_via,
       salary_year_avg, job_schedule_type, job_work_from_home
FROM data_jobs.job_postings_fact
ORDER BY job_id
LIMIT 500;
```

The screenshot in the README shows this actual run. The export was used unchanged except for placing it in this folder. Empty salary cells are read as null; `job_work_from_home` is a Boolean.

## Table at this checkpoint

One row represents one job posting. Only the columns needed for these exercises are included; this is not the complete source-table schema.

| Column | Local inferred type | Use in the exercises |
| --- | --- | --- |
| `job_id` | BIGINT | Posting identifier and repeatable ordering |
| `job_title_short` | VARCHAR | Standardised role label used in filters |
| `job_title` | VARCHAR | Original title text used with DISTINCT |
| `job_location` | VARCHAR | Location label, including the value Anywhere |
| `job_via` | VARCHAR | Posting source label |
| `salary_year_avg` | DOUBLE, nullable | Recorded annual salary value; no currency conversion is performed |
| `job_schedule_type` | VARCHAR, nullable | Schedule label such as Full-time or Contractor |
| `job_work_from_home` | BOOLEAN | Work-from-home flag, distinct from location text |

This is a small historical educational excerpt: 500 rows, 500 distinct job IDs, seven non-null annual salaries. It is not representative and should not support job-market or salary conclusions. It intentionally makes missing values visible. No company or skills tables are included, so this is not the full course schema.

Source: [SQL Data Engineering Course](https://github.com/lukebarousse/SQL_Data_Engineering_Course), [course page](https://www.lukebarousse.com/sql-de). Source ownership and terms remain with their respective holders; inclusion here does not relicense the data. Refreshing the source may change rows or results.
