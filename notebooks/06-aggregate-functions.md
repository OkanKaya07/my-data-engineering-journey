# 1.6 Aggregate Functions

## What I learned

The distinction I wanted to get right was COUNT(*) versus COUNT(column). Missing salaries change the second count. I then summarised values with SUM, AVG, MIN, MAX and MEDIAN, grouped by role and country, and used HAVING to filter the groups.

## In MotherDuck

![COUNT(*) and COUNT(column) with their actual MotherDuck outputs](../assets/screenshots/motherduck-aggregate-counts.png)

COUNT(*) and COUNT(column) with their actual MotherDuck outputs.

![My saved HAVING query and its real output](../assets/screenshots/motherduck-aggregate-having.png)

My saved role summary with HAVING and the actual eight-row output.

## My saved queries

These are the SQL cells from my **1.6 Aggregate Functions** notebook, in their saved order. The [SQL file](../sql/06-aggregate-functions.sql) keeps the same cell boundaries. English explanations sit outside the query so the column layout remains easy to read.

### 1. Count matching postings

COUNT(*) includes every row matching the Data Engineer filter. This run returned 391957 in the full historical course database.

```sql
-- I learned that COUNT(*) includes every matching row.
-- COUNT(salary_year_avg) only counts recorded annual salaries.
SELECT
  COUNT(*)
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
```

### 2. Count recorded annual salaries

COUNT(salary_year_avg) skips missing annual salaries. With the same role filter it returned 10551, rather than the full posting count.

```sql
SELECT
  COUNT(salary_year_avg)
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
```

### 3. Count distinct roles

COUNT(DISTINCT ...) counts different non-null role labels.

```sql
SELECT
  COUNT(DISTINCT job_title_short)
FROM
  job_postings_fact
```

### 4. Calculate a mean from SUM and COUNT

The denominator counts the non-null salary values that contributed to the sum. Using COUNT(*) would answer a different question when salaries are missing.

```sql
SELECT
  SUM(salary_year_avg) / COUNT(salary_year_avg)
FROM
  job_postings_fact
```

### 5. Compare the manual mean with AVG

AVG ignores NULL values and can be checked against SUM divided by COUNT(column). An empty input needs separate care; the original exploratory cell is preserved as written.

```sql
SELECT
  AVG(salary_year_avg),
  SUM(salary_year_avg) / COUNT(salary_year_avg)
FROM
  job_postings_fact
```

### 6. Group by country and role

One result row now represents a country-and-role combination. Both non-aggregated columns belong in GROUP BY.

```sql
SELECT
  job_country,
  job_title_short,
  AVG(salary_year_avg) AS avg_salary
FROM
  job_postings_fact
GROUP BY
  job_country,
  job_title_short
ORDER BY
  avg_salary DESC
```

### 7. Try GROUP BY ALL

This DuckDB convenience groups the selected non-aggregated columns. The earlier explicit grouping makes the intended keys easier to see.

```sql
SELECT
  job_country,
  job_title_short,
  MIN(salary_year_avg) AS min_salary,
  AVG(salary_year_avg) AS avg_salary,
  MAX(salary_year_avg) AS max_salary
FROM
  job_postings_fact
GROUP BY ALL
ORDER BY
  avg_salary DESC
```

### 8. Compare average, median and maximum

MEDIAN is the middle of the ordered non-null values (the average of the middle two for an even count). Large values can move the mean more than the median. Group size and source quality still matter.

```sql
SELECT
  job_title_short,
  AVG(salary_year_avg) AS avg_salary,
  MEDIAN(salary_year_avg) AS median_salary,
  MAX(salary_year_avg) AS max_salary
FROM
  job_postings_fact
GROUP BY
  job_title_short
ORDER BY
  avg_salary DESC
```

### 9. Filter grouped results with HAVING

HAVING filters the role summaries after aggregation. This saved cell uses the median_salary alias, which DuckDB accepts; alias rules vary across SQL engines. The historical data is for learning SQL, not drawing current market conclusions.

```sql
SELECT
  job_title_short,
  AVG(salary_year_avg) AS avg_salary,
  MEDIAN(salary_year_avg) AS median_salary,
  MAX(salary_year_avg) AS max_salary
FROM
  job_postings_fact
GROUP BY
  job_title_short
HAVING
  median_salary > 100_000
ORDER BY
  avg_salary DESC
```

---

Source: my saved MotherDuck practice while following [Luke Barousse’s Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). The explanations were checked against the corresponding course transcript. The transcript and course slides are not redistributed.
