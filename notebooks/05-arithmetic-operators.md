# 1.5 Arithmetic Operators

## What I learned

I first used SELECT like a calculator, then applied the same operators to salary columns. The salary-band exercises helped me distinguish a calculation I create from a value that was actually stored in the source. The assumed annual-to-hourly conversion also depends on the number of working hours I choose.

## In MotherDuck

![My multiplication query, English comments and actual hourly-value results](../assets/screenshots/motherduck-arithmetic.png)

My multiplication query, English comments and actual hourly-value results.

## My saved queries

These are the SQL cells from my **1.5 Arithmetic Operators** notebook, in their saved order. The [SQL file](../sql/05-arithmetic-operators.sql) keeps the same cell boundaries. English explanations sit outside the query so the column layout remains easy to read.

### 1. Addition

11 plus 2 returns 13. A calculation can run without a FROM clause.

```sql
-- I used SELECT as a calculator before applying the operators to columns.
SELECT 11+2
```

### 2. Subtraction

11 minus 2 returns 9.

```sql
SELECT 11-2
```

### 3. Power in DuckDB

`^` is the power operator in DuckDB: 11 squared is 121. Check the meaning of this symbol when switching SQL engines.

```sql
SELECT 11^2
```

### 4. Remainder

`%` returns the remainder of a division. Here 11 divided by 2 leaves 1; it is not the wildcard meaning of percent inside a LIKE pattern.

```sql
SELECT 11 % 2
```

### 5. Division

`11 / 2` returns 5.5 in DuckDB.

```sql
SELECT 11/2
```

### 6. Integer division

With these integer inputs, `11 // 2` returns 5.

```sql
SELECT 11//2
```

### 7. Multiplication

`11 * 2` returns 22.

```sql
SELECT 11*2
```

### 8. Parentheses and a midpoint

The parentheses calculate the sum before dividing by two; this expression returns 150.

```sql
SELECT (222+78)/2
```

### 9. Add and subtract a fixed amount

These fixed lower and upper values are calculated by subtracting and adding 5 to the recorded hourly value. They do not recover the advert’s original salary range.

```sql
SELECT
job_id,
job_title_short,
salary_hour_avg - 5 AS salary_hour_min,
salary_hour_avg,
salary_hour_avg + 5 AS salary_hour_max,
FROM
job_postings_fact
WHERE
salary_hour_avg IS NOT NULL
```

### 10. Multiply by a percentage

The multipliers 0.80 and 1.20 create a hypothetical band. The real hourly values come from the course table; the calculated bounds are a practice scenario.

```sql
-- I used multiplication to practise a hypothetical 20% salary band.
-- These calculated bounds are not the original advertised salary range.
SELECT
job_id,
job_title_short,
salary_hour_avg * .80 AS salary_hour_min,
salary_hour_avg,
salary_hour_avg * 1.2 AS salary_hour_max,
FROM
job_postings_fact
WHERE
salary_hour_avg IS NOT NULL
```

### 11. Convert annual salary with an assumption

The denominator assumes 52 weeks and 40 hours per week. The OR condition retains rows with either salary measure. A missing annual value remains missing after division.

```sql
SELECT
job_id,
job_title_short,
salary_hour_avg,
salary_year_avg / (52*40) AS hourly_year_salary
FROM
job_postings_fact
WHERE
salary_year_avg IS NOT NULL OR  salary_hour_avg IS NOT NULL
```

### 12. Filter values divisible by one thousand

`salary_year_avg % 1000 = 0` keeps values divisible by 1000. This is a numeric test, not a claim about the formatting of an original job advert.

```sql
SELECT
job_id,
job_title_short,
salary_year_avg
FROM
job_postings_fact
WHERE
salary_year_avg IS NOT NULL
AND salary_year_avg % 1000 = 0
```

---

Source: my saved MotherDuck practice while following [Luke Barousse’s Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). The explanations were checked against the corresponding course transcript. The transcript and course slides are not redistributed.
