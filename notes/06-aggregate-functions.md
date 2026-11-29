# Aggregate functions: moving from rows to summaries

The part I needed to slow down on was the denominator. `COUNT(*)` and `COUNT(salary_year_avg)` answer different questions. The first counts postings, while the second counts postings with a recorded annual salary.

In my MotherDuck run on the full historical course database, the Data Engineer filter returned **391,957 postings**, but only **10,551 recorded annual salaries**. These cloud results are separate from the 500-row offline extract; neither is a current labour-market estimate.

| Function | What it does with the input |
| --- | --- |
| `COUNT(*)` | Counts all rows |
| `COUNT(column)` | Counts non-null values |
| `COUNT(DISTINCT column)` | Counts different non-null values |
| `SUM(column)` | Adds non-null numbers |
| `AVG(column)` | Averages non-null numbers |
| `MIN(column)`, `MAX(column)` | Finds the smallest and largest non-null value |
| `MEDIAN(column)` | Finds the middle of the ordered non-null values; for an even count, averages the middle two |

For these salary examples, `SUM(salary_year_avg) / COUNT(salary_year_avg)` matches `AVG(salary_year_avg)`. Dividing by `COUNT(*)` would give a different result when salaries are missing. The practice query uses `NULLIF(count, 0)` to avoid a zero denominator. Most aggregates return `NULL` for no available values; `COUNT` returns zero. Adding all posting salaries is a SQL exercise, not a company's payroll.

## GROUP BY and HAVING

I first grouped by role, then tried role plus country in MotherDuck. Every additional grouping column changes what one result row represents. I now keep `salary_count` next to a salary summary: a high average based on one salary needs a different interpretation from a large group.

Read the query in this order:

1. `FROM` chooses the input table.
2. `WHERE` filters individual input rows.
3. `GROUP BY` collects rows with the same group keys.
4. Aggregate functions calculate one summary per group.
5. `HAVING` keeps or removes whole groups.
6. `ORDER BY` sorts the resulting summaries.

This is a learning model of the logical result, not a description of the database's physical execution plan. The [diagram](../assets/diagrams/aggregation-flow.svg) keeps the row and group filters separate.

My original `HAVING median_salary > 100_000` works in DuckDB. The practice version writes `HAVING MEDIAN(salary_year_avg) > 100000` so the condition is easier to transfer to other SQL dialects. `GROUP BY ALL` is convenient in DuckDB, but explicit group columns make my intention clearer. Function support and alias rules should be checked for the target engine.

![Role-level aggregates and HAVING executed in MotherDuck](../assets/screenshots/motherduck-aggregate-having.png)

The screenshot uses the **full course database**. The saved [offline notebook](../notebooks/06-aggregate-functions.ipynb) uses only the bundled 500 rows and therefore has different results. That extract has seven annual salaries and is not representative. The country column is not included, so country-grouping cells remain in the [original SQL](../sql/original/aggregate-functions.sql) for MotherDuck rather than being presented as offline results.

## Mean and median

A large value can move the mean much more than the median. The notebook uses a clearly synthetic example to check this, separately from the job data. The median still does not fix selection bias, missing salaries, mixed countries or questionable source values. These are SQL exercises, not salary advice.

Next I want to get more comfortable checking group sizes before interpreting a result. Source: Luke Barousse's [course transcript](https://www.youtube.com/watch?v=ol9_NnC9-cc), aggregate lesson, and my saved MotherDuck notebook **1.6 Aggregate Functions**.
