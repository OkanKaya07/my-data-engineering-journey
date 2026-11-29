# Operators: expressing the condition I mean

Source: [operators and functions chapter](https://www.youtube.com/watch?v=ol9_NnC9-cc). These notes cover the comparison and logical-operator exercises; arithmetic and aggregate functions now have their own linked lessons in the repository index.

| Operator | Meaning | Practice example |
| --- | --- | --- |
| `=` | Equal | `job_schedule_type = 'Contractor'` |
| `!=` or `<>` | Not equal | `job_schedule_type != 'Contractor'` |
| `<`, `<=`, `>`, `>=` | Strict or inclusive comparison | `salary_year_avg <= 100000` |
| `AND` | Both conditions must be true | Data Engineer and remote |
| `OR` | At least one condition must be true | Data Engineer or Senior Data Engineer |
| `NOT` | Negate a condition | Exclude a particular combination |
| `BETWEEN` | Inclusive range | `salary_year_avg BETWEEN 100000 AND 200000` |
| `IN` | Membership in a list | A set of accepted job titles |

## The range mistake worth keeping

One original cell includes `BETWEEN 100000 AND 200000` followed by a commented alternative using strict `>` and `<`. They differ at exactly 100000 and 200000. The equivalent pair is **`>= 100000 AND <= 200000`**. The second notebook runs a tiny, clearly labelled synthetic boundary check so this difference is visible even when the course extract lacks those exact values.

## NULL introduces a third truth value

SQL conditions can be true, false or unknown. `WHERE` keeps only true rows. Comparing a missing salary with a number yields unknown, as does `NULL = NULL`; use `IS NULL` instead. Also, `job_schedule_type != 'Contractor'` excludes null schedules. To include them, explicitly add `OR job_schedule_type IS NULL` if that is the intended rule.

## Reading my combined filter

![Combined SQL filter: role and salary group AND location or remote group](../assets/diagrams/combined-filter.png)

The two role branches belong inside one parenthesised group. The location/remote test is a second group joined with `AND`. Without the grouping, operator precedence can let some rows bypass part of the intended filter.

The `NOT (job_location = 'Anywhere' AND job_work_from_home = FALSE)` exercise negates one particular combination. It does **not** simply select remote jobs: an ordinary on-site row in another location can pass it. The two remote-related columns should not be treated as interchangeable.

## How I check a query before trusting it

First describe the condition in plain English, then inspect a small ordered result. Check boundaries and nulls separately. Finally, distinguish the returned preview from the complete matching population. This repository's saved outputs use only the offline extract; they are not full-database counts or a salary analysis.
