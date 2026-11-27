# Wildcards & Aliases

I started this section with a question: what if I know part of a job title, but not the exact wording? Equality was useful for exact values. `LIKE` lets me describe a text pattern instead.

This follows the **Wildcards & Aliases** lesson in Luke Barousse's [bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). I used the transcript to follow the examples, then tried the queries in MotherDuck. The [executed notebook](../notebooks/03-wildcards-aliases.ipynb) repeats them locally, with clearly labelled extra checks.

## Start with the pattern

| Pattern | What it asks for | Example that matches |
| --- | --- | --- |
| `LIKE 'Data Analyst'` | The complete text, with no wildcard | `Data Analyst` |
| `LIKE 'Data%'` | Starts with Data | `Data Engineer` |
| `LIKE '%Analyst'` | Ends with Analyst | `Senior Data Analyst` |
| `LIKE '%Data Analyst%'` | Contains this phrase | `Senior Data Analyst / Platform Experience` |
| `LIKE 'Data_Engineer'` | Exactly one character between Data and Engineer | `Data Engineer` or `Data-Engineer` |
| `LIKE 'Columbus, __'` | Exactly two characters after Columbus, comma and space | `Columbus, OH` |

The difference I want to remember is **any length versus exactly one character**. `%` can even match nothing: `Analyst` matches `%Analyst%`. `_` cannot disappear, so `DataEngineer` does not match `Data_Engineer`. Two underscores require two characters; they do not check that those characters form a real state abbreviation.

## What I ran in MotherDuck

### 1. One character at a time

```sql
SELECT job_id, job_title, job_location
FROM data_jobs.job_postings_fact
WHERE job_location LIKE 'Columbus, __'
ORDER BY job_id
LIMIT 10;
```

The real preview included locations such as **Columbus, OH**, **Columbus, GA**, and **Columbus, NC**. That made the two underscores easier to understand than just reading their definition. These are ten preview rows, not the total number of matching postings.

![MotherDuck underscore query and actual city results](../assets/screenshots/motherduck-wildcards-underscore.jpg)

### 2. Find a phrase inside an original title

```sql
SELECT job_id, job_title, job_title_short, job_location
FROM data_jobs.job_postings_fact
WHERE job_title LIKE '%Data Analyst%'
ORDER BY job_id
LIMIT 10;
```

I kept `job_title` and `job_title_short` beside each other. One is the original wording, while the other is the cleaned role category. The preview included longer titles such as `Jr. Data Analyst` and `Loyalty Data Analyst III`, rather than only the exact title `Data Analyst`.

### 3. Give the output readable names

```sql
SELECT j.job_id AS id,
       j.job_title AS original_title,
       j.job_location AS location,
       j.job_via AS platform
FROM data_jobs.job_postings_fact AS j
WHERE j.job_title LIKE '%Data Analyst%'
ORDER BY j.job_id
LIMIT 10;
```

Here `original_title` is a column alias and `j` is a table alias. I am naming the result, not renaming the stored column. The `j.` prefix says which table supplies a column; it becomes more useful when several tables are involved. For now, I am still using one table.

![MotherDuck column and table aliases with renamed result headings](../assets/screenshots/motherduck-wildcards-aliases.jpg)

The lesson also shows aliases without `AS`, such as `SELECT job_id id`. That works in this example, but I prefer keeping `AS` so the intention is obvious.

## Putting the conditions together

The lesson's final example looks for titles containing **Data or Software**, also containing **Engineer**, and excluding **Senior or Sr** patterns. I kept the `OR` conditions inside parentheses so the other conditions apply to both branches. The [SQL file](../sql/practice/03-wildcards-aliases.sql) and notebook include the case-sensitive `LIKE` version.

I also checked letter case directly in MotherDuck:

```sql
SELECT
  'Data Analyst' LIKE '%Analyst%' AS same_case,
  'Data Analyst' LIKE '%analyst%' AS different_case,
  'Data Analyst' ILIKE '%analyst%' AS ignore_case;
```

The results were **true, false, true**. `ILIKE` is my extra DuckDB check, rather than something I am presenting as part of the transcript. [DuckDB's documentation](https://duckdb.org/docs/2.0/sql/functions/pattern_matching) describes it as the case-insensitive alternative.

```sql
SELECT job_id AS id, job_title AS title,
       job_location AS location, job_via AS platform
FROM data_jobs.job_postings_fact
WHERE (job_title ILIKE '%data%' OR job_title ILIKE '%software%')
  AND job_title ILIKE '%engineer%'
  AND NOT (job_title ILIKE '%senior%' OR job_title ILIKE '%sr%')
ORDER BY job_id
LIMIT 10;
```

![MotherDuck combined pattern filter, aliases and real results](../assets/screenshots/motherduck-wildcards-combined-ilike.jpg)

One limitation is visible in the actual result: **Data Engineering Manager** passes this filter. Also, a broad `%sr%` exclusion can catch a title mentioning **SRE**. This is a useful text-search exercise, not proof that every returned job is junior or suitable for a student. The notebook uses invented titles to make those edge cases explicit.

## Two details I do not want to mix up

`IN ('%Data%', '%Software%')` compares those complete literal strings. It does not search for patterns. For this exercise I need `LIKE '%Data%' OR LIKE '%Software%'`, repeating the column before each `LIKE`.

Missing text is another boundary: `NULL LIKE '%Data%'` is unknown, so it is not kept by `WHERE`. A missing title is not the same as a title that definitely lacks the phrase.

## Repeating this offline

The MotherDuck screenshots use the full course table. The portable notebook uses the existing **500-row extract**, which has **0** matching Columbus rows and **119** titles matching `%Data Analyst%`. An empty offline city result is therefore expected; it is not a failed query. All job previews are bounded, and synthetic teaching strings are clearly separated from course records.

The screenshots are actual browser captures with no visible pointer. The full-cloud SQL is in [04-motherduck-wildcards.sql](../sql/practice/04-motherduck-wildcards.sql); the local examples are in [03-wildcards-aliases.sql](../sql/practice/03-wildcards-aliases.sql).

Sources: [course video](https://www.youtube.com/watch?v=ol9_NnC9-cc), [official lesson outline](https://www.lukebarousse.com/sql-de), and the DuckDB reference linked above. These are original learning notes and worked exercises; the transcript is not redistributed.

Next topic: **Arithmetic Operators**.
