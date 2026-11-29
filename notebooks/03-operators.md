# 1.3 Operators

## What I learned

I practised turning a condition into a WHERE clause. `AND` makes conditions apply together; `OR` allows alternatives. The combined salary-and-location exercise made parentheses useful: the city or remote condition should apply to both role groups.

## In MotherDuck

![My combined operator query in the same vertical SQL layout](../assets/screenshots/motherduck-operators.png)

My combined operator query in the same vertical SQL layout.

![The actual result preview from the combined operator query](../assets/screenshots/motherduck-operators-result.png)

The actual result preview from the combined operator query.

## My saved queries

These are the SQL cells from my **1.3 Operators** notebook, in their saved order. The [SQL file](../sql/03-operators.sql) keeps the same cell boundaries. English explanations sit outside the query so the column layout remains easy to read.

### 1. Filter a location

This compares the location text with `Anywhere`. That text and the work-from-home flag are separate attributes.

```sql
-- I practised comparisons and combined conditions with AND, OR and NOT.
-- I use parentheses to make the intended grouping clear.
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
FROM
  job_postings_fact
WHERE
  job_location = 'Anywhere'
```

### 2. Check the remote flag

This checks the Boolean `job_work_from_home` column rather than the location label.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_work_from_home,
FROM
  job_postings_fact
WHERE
  job_work_from_home = True
```

### 3. Keep contractor rows

`=` selects the specified schedule type.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_schedule_type = 'Contractor'
```

### 4. Exclude contractor rows

`!=` excludes that schedule value. Rows with a NULL schedule do not automatically pass this comparison.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_schedule_type != 'Contractor'
```

### 5. Compare salary values

`<=` includes the endpoint of 100000.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  salary_year_avg <= 100000
```

### 6. Combine conditions with AND

Both the Data Engineer label and the remote flag must match.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
  AND  job_work_from_home = True
```

### 7. Allow alternatives with OR

Either of the two role labels can pass. This is not the same as requiring both labels in one row.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_title_short = 'Data Engineer'
  OR job_title_short = 'Senior Data Engineer'
```

### 8. Negate a grouped condition

`NOT` negates this particular two-part condition. It does not mean “select only remote jobs”.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE NOT
  (job_location = 'Anywhere'
  AND job_work_from_home = FALSE)
```

### 9. Use an inclusive range

`BETWEEN` includes 100000 and 200000. The commented strict `>` and `<` alternative excludes those endpoints, so the two are not equivalent.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
FROM
  job_postings_fact
WHERE
  salary_year_avg BETWEEN  100000 AND 200000 --Inclusive
  --salary_year_avg > 100_000 AND salary_year_avg < 200_000
```

### 10. Use an IN list

`IN` matches one of the listed literal role labels.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
  job_title_short IN ('Data Analyst' , 'Data Engineer' , 'Senior Data Engineer')
```

### 11. Combine role, salary and location conditions

The first parenthesised group sets different salary ranges for two roles. AND then applies the city-or-remote group to both. The unbounded original cell is preserved.

```sql
SELECT
  job_id,
  job_title_short,
  job_location,
  job_via,
  salary_year_avg,
  job_schedule_type
FROM
  job_postings_fact
WHERE
(
  (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN  75_000 AND 100_000)
  OR
  (job_title_short = 'Data Analyst' AND salary_year_avg BETWEEN  100_000 AND 125_000)
)
  AND
  (job_location IN ('Bentonville, AR' , 'San Diego, CA')
  OR
  job_work_from_home = TRUE)
ORDER BY
  salary_year_avg DESC
```

### 12. Repeat the combined filter with a bounded preview

This existing extra preview repeats the filter with an explicit order and `LIMIT 20`. Its columns are now written on separate lines like the rest of my notebook. It is the same exercise, not a new topic.

```sql
-- Role-specific salary ranges, with a city or remote condition.
SELECT
  job_id,
  job_title_short,
  job_location,
  salary_year_avg
FROM
  data_jobs.job_postings_fact
WHERE
(
  (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN 75000 AND 100000)
  OR
  (job_title_short = 'Data Analyst' AND salary_year_avg BETWEEN 100000 AND 125000)
)
AND
(
  job_location IN ('Bentonville, AR', 'San Diego, CA')
  OR job_work_from_home = TRUE
)
ORDER BY
  salary_year_avg DESC,
  job_id
LIMIT 20;
```

---

Source: my saved MotherDuck practice while following [Luke Barousse’s Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). The explanations were checked against the corresponding course transcript. The transcript and course slides are not redistributed.
