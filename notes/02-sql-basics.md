# Basic SQL: getting a result I can explain

Source: [setup and basics, 01:06:01](https://www.youtube.com/watch?v=ol9_NnC9-cc&t=3961s). The [first notebook](../notebooks/01-sql-basics.ipynb) follows my saved Basic Keywords exercises.

```sql
SELECT job_id, job_location
FROM job_postings_fact
ORDER BY job_id
LIMIT 10;
```

`FROM` identifies the table; `SELECT` chooses the columns in the result. `WHERE` filters rows. `ORDER BY` sorts them, and `LIMIT` bounds the returned preview. This is a useful logical reading order, not a promise about the database engine's physical execution plan.

| Keyword | What my exercise checks | Detail that matters |
| --- | --- | --- |
| `SELECT *` | Inspect a table's available columns | A small preview is easier to inspect than an unbounded result. |
| `SELECT a, b` | Return only the attributes I need | Selecting columns is projection; filtering rows is a different operation. |
| `DISTINCT a, b` | Remove duplicate pairs | It does not separately deduplicate each column. |
| `WHERE` | Keep rows satisfying a condition | Text values use single quotes. |
| `IS NOT NULL` | Keep rows with a recorded salary | Missing salary is not a zero salary. |
| `ORDER BY ... DESC` | Put larger salaries first | Add a tie-breaker for a stable preview; state how nulls are handled. |
| `LIMIT 10` | Read ten rows | Without sorting, “first” is not a dependable business meaning. |

SQL comments help record intent: `--` comments to the end of a line, and `/* ... */` encloses a block. A comment should explain the reason for a choice rather than simply repeat the syntax.

My originals use a few DuckDB-friendly conveniences, including trailing commas and a generated `FROM ... SELECT ...` preview. The cleaned practice versions use conventional `SELECT ... FROM ...` and omit trailing commas to make them easier to reuse elsewhere. The generated `company_dim` cell is preserved as exploration; no join exercise is claimed yet.

## Missing values and salary ordering

The small extract has many missing salaries. That is a property of this extract, not evidence of a market trend. The notebook explicitly uses `IS NOT NULL` and `NULLS LAST` where appropriate. A salary-sorted list containing only known salaries answers a narrower question than “all jobs ranked by pay”.

## Working with the full course database

The original queries were written against `data_jobs.job_postings_fact` in MotherDuck. The notebook loads a 500-row CSV into a local table of the same name without the database prefix. The query concepts are the same, but the available rows and result counts are different. See [the export details](../data/README.md).
