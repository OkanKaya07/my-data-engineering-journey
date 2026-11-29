# 1.4 Wildcards & Aliases

## What I learned

I used LIKE to match part of a location or title instead of requiring the whole text to match. Then I used AS to make result headings easier to read. My last cell combines title patterns and excludes some senior-title patterns; it is a text filter, not a reliable classification of every job’s seniority.

## In MotherDuck

![The underscore wildcard query and real location matches in MotherDuck](../assets/screenshots/motherduck-wildcards.png)

The underscore wildcard query and real location matches in MotherDuck.

## My saved queries

These are the SQL cells from my **1.4 Wildcards & Aliases** notebook, in their saved order. The [SQL file](../sql/04-wildcards-aliases.sql) keeps the same cell boundaries. English explanations sit outside the query so the column layout remains easy to read.

### 1. Match two characters with underscores

Each `_` matches exactly one character. `Columbus, __` therefore accepts two characters after the comma and space. The screenshot shows matches from several state codes.

```sql
-- Each underscore matches exactly one character.
-- Here two underscores stand for a two-character state code.
SELECT
job_id,
job_title,
job_location
FROM
job_postings_fact
WHERE
job_location LIKE 'Columbus, __'
ORDER BY job_id
```

### 2. Match part of a title with percent signs

`%` matches zero or more characters around Data Analyst. `job_title` is the original title, so its matches need not all share one cleaned `job_title_short` value.

```sql
-- Percent can match zero, one, or many characters.
-- This searches the original title, not the cleaned role category.
SELECT
job_id,
job_title,
job_title_short,
job_location
FROM
job_postings_fact
WHERE
job_title LIKE '%Data Analyst%'
ORDER BY job_id
```

### 3. Give the output columns aliases

`AS` changes the heading in the result. It does not rename the column in the source table.

```sql
-- AS changes the output heading; it does not rename the source column.
SELECT
job_id AS id,
job_title AS original_title,
job_title_short AS category,
job_location AS location,
job_via AS platform
FROM
job_postings_fact
WHERE
job_title LIKE '%Data Analyst%'
```

### 4. Combine title patterns

The parentheses group the Data-or-Software alternatives before the Engineer and senior-pattern conditions. LIKE is case-sensitive here. These particular patterns can still miss some title variations.

```sql
-- Lesson-style title filter: group the OR conditions first.
-- LIKE is case-sensitive here, so these patterns use title case.
SELECT
job_id AS id,
job_title AS title,
job_location AS location,
job_via AS platform
FROM
job_postings_fact
WHERE
(job_title LIKE '%Data%' OR job_title LIKE '%Software%')
  AND job_title LIKE '%Engineer%'
  AND NOT (job_title LIKE '%Senior%' OR job_title LIKE '%Sr%')
```

---

Source: my saved MotherDuck practice while following [Luke Barousse’s Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). The explanations were checked against the corresponding course transcript. The transcript and course slides are not redistributed.
