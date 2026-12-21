# Data modelling, JOINs and SQL execution order

I used my three VS Code lesson files to move from inspecting tables to combining them and checking a query plan. The comments in the SQL files explain each step. These are learning exercises on Luke Barousse's historical course database, not current job-market research.

| Lesson | SQL with my notes | Actual saved terminal output |
| --- | --- | --- |
| 1.10 Data modelling | [SQL](../sql/lessons/1.10/1.10_Data_Modelling.sql) | [Output](../results/sql-lessons/1.10_Data_Modelling-output.txt) |
| 1.11 JOINs | [SQL](../sql/lessons/1.11/1.11_JOINS.sql) | [Output](../results/sql-lessons/1.11_JOINS-output.txt) |
| 1.12 Order of execution | [SQL](../sql/lessons/1.12/1.12_Order_Execution.sql) | [Output](../results/sql-lessons/1.12_Order_Execution-output.txt) |

## 1.10: understand the tables first

A database contains schemas, schemas contain tables, and tables contain columns. A primary key identifies a row. A foreign key describes a reference to another table's key. I inspect declared constraints rather than assuming every relationship in a diagram is enforced by the database.

![The four course tables and their key relationships](../assets/diagrams/course-data-model.svg)

The diagram shows the intended relationships. Company and skill attributes live in their own dimension tables. The bridge table holds job/skill pairs, so a job can have several recorded skills and a skill can belong to many jobs.

I used information_schema.tables to discover tables, information_schema.columns to inspect column types, and information_schema.table_constraints to check declared constraints. PRAGMA show_tables and show_tables_expanded are DuckDB shortcuts. DESCRIBE inspects structure, not the contents of the job table.

My CLI renders DESCRIBE differently from the older CLI in the video. SELECT * FROM (DESCRIBE job_postings_fact) displays the same metadata as a normal six-column result.

The exact counts in this run were:

| Table | Rows |
| --- | ---: |
| job_postings_fact | 1,615,930 |
| company_dim | 215,940 |
| skills_job_dim | 7,193,426 |
| skills_dim | 262 |

![Lesson 1.10 code and its real terminal result in VS Code](../assets/screenshots/sql-lessons/1.10-code-output.png)

## 1.11: choose what a JOIN should preserve

The ON condition connects related keys. In this example job_postings_fact.company_id matches company_dim.company_id; job_id and company_id have different meanings even if some values happen to be equal.

| JOIN | Rows kept | What missing matches look like |
| --- | --- | --- |
| INNER | Matches on both sides | Unmatched rows are excluded |
| LEFT | Every left-side row, plus any matches | Right-side fields are NULL |
| RIGHT | Every right-side row, plus any matches | Left-side fields are NULL |
| FULL OUTER | Matches and unmatched rows from either side | Fields on the absent side are NULL |

A join can produce several rows for one input row when several matches exist. For jobs and skills, I follow job_postings_fact -> skills_job_dim -> skills_dim. The result is one row per matching job/skill pair, not one row per job. COUNT(*) on this result would count pairs; COUNT(DISTINCT job_id) counts jobs.

The company-join check returned 1,615,930 joined rows, 1,615,930 distinct jobs and zero jobs without a matching company. That observation explains why some company join previews look identical in this dataset; it is not a general guarantee for other data.

No recorded skill does not mean a job requires no skills. It means this dataset has no matching recorded skill for that job.

![Lesson 1.11 code and its real terminal result in VS Code](../assets/screenshots/sql-lessons/1.11-code-output.png)

### Why my first ten rows differed from the video

LIMIT 10 without ORDER BY does not define which ten rows to return. Storage order, parallel execution and the query plan can change the preview. Most saved previews now use ORDER BY on the relevant keys. My first wide preview intentionally keeps the original unsorted LIMIT example and explains the difference. Terminal ellipses also hide columns; they do not mean those columns were dropped.

## 1.12: written SQL and logical processing are different

My question was: which companies posted more than 3,000 jobs in the United States? I built the query in stages rather than writing every clause at once.

![Logical SQL processing order](../assets/diagrams/sql-processing-order.svg)

FROM and JOIN establish rows. WHERE keeps individual US postings. GROUP BY forms company-name groups. HAVING keeps groups above the threshold. SELECT produces the result columns. ORDER BY ranks the counts, and LIMIT keeps at most ten groups.

My first attempt selected a company name alongside COUNT without GROUP BY. It cannot choose a single company name for the combined rows, so it raises a binder error. That attempt remains as a commented example; the executable statements run successfully.

The final query returned eight company-name groups above the threshold, so LIMIT 10 correctly returned fewer than ten rows. beBee Careers led this historical result with 10,507 postings. Grouping by name combines different company IDs with the same name; adding company_id to GROUP BY would preserve separate company entities.

EXPLAIN shows the physical plan without executing the SELECT. EXPLAIN ANALYZE executes it and reports actual row counts and timings. The optimizer can push filters down or change join order while preserving the query's meaning. Timings vary with caches, hardware and cloud conditions and are not a benchmark here.

![Lesson 1.12 code and its real terminal result in VS Code](../assets/screenshots/sql-lessons/1.12-code-output.png)

## Run the same files in VS Code

Open this repository folder, choose Terminal -> New Terminal -> Git Bash, and make sure DuckDB CLI is on PATH. These lessons need an authenticated MotherDuck connection with the course database attached as data_jobs. They use the full course tables; the repository's small local sample cannot reproduce these counts or relationships. Keep credentials outside Git.

From the repository root:

```

duckdb md:data_jobs

```

Then, inside DuckDB, run one lesson at a time:

```

.maxrows 12
.read sql/lessons/1.10/1.10_Data_Modelling.sql
.read sql/lessons/1.11/1.11_JOINS.sql
.read sql/lessons/1.12/1.12_Order_Execution.sql

```

.maxrows changes how many rows the CLI displays; SQL LIMIT changes how many rows the query returns. The saved files use bounded previews for formerly unbounded exploration. Comments explain where removing LIMIT would restore the full result.

All three files were executed from VS Code's integrated Git Bash terminal with DuckDB CLI 1.5.6 and completed with exit code 0. The output files contain the executed statements and actual results; large metadata results use the CLI's display limit. The screenshots display the results from direct DuckDB reruns beside the SQL in VS Code. The capture excludes the mouse pointer without changing the system cursor.

## Reference

Based on my lesson files, the relevant English transcript and [Luke Barousse's Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). The notes summarize the ideas in my own words; the full transcript and database are not redistributed. Project #1 is the next topic and is not included in this update.
