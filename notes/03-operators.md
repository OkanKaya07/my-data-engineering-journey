# Operators: expressing the condition I mean

Source: [operators and functions chapter, 01:39:28](https://www.youtube.com/watch?v=ol9_NnC9-cc&t=5968s). My checkpoint is around two hours, through the comparison and logical-operator exercises, not the entire chapter.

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

```mermaid
flowchart TD
    KEEP[Keep the row] --> BOTH[AND: satisfy both groups]
    BOTH --> ROLE[OR: role and salary branch]
    BOTH --> PLACE[OR: location or remote]
    ROLE --> DE[Data Engineer AND salary 75000 to 100000]
    ROLE --> DA[Data Analyst AND salary 100000 to 125000]
    PLACE --> LOC[Location in Bentonville or San Diego]
    PLACE --> REM[Work-from-home flag is true]
```

The two role branches belong inside one parenthesised group. The location/remote test is a second group joined with `AND`. Without the grouping, operator precedence can let some rows bypass part of the intended filter.

The `NOT (job_location = 'Anywhere' AND job_work_from_home = FALSE)` exercise negates one particular combination. It does **not** simply select remote jobs: an ordinary on-site row in another location can pass it. The two remote-related columns should not be treated as interchangeable.

## How I check a query before trusting it

First describe the condition in plain English, then inspect a small ordered result. Check boundaries and nulls separately. Finally, distinguish the returned preview from the complete matching population. This repository's saved outputs use only the offline extract; they are not full-database counts or a salary analysis.
