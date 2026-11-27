# My Data Engineering Journey

I'm Okan, an Industrial Mathematics master's student at TU Dortmund. This is my learning journal while following Luke Barousse's [Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). I wanted somewhere to keep the SQL I actually tried, the ideas that started making sense, and the details I need to revisit.

**Topics covered: data engineering foundations, basic SQL, comparison/logical operators, and wildcards/aliases.** The course continues well beyond this point. This repository records practice, not professional data engineering experience or completion of the bootcamp.

![Learning map](assets/diagrams/learning-map.png)

## Start here

| Topic | Notes | Practice |
| --- | --- | --- |
| Data engineering lifecycle, storage, ETL/ELT, undercurrents | [Foundations](notes/01-foundations.md) | Original diagrams in the notes |
| SELECT, FROM, DISTINCT, WHERE, NULL, ORDER BY, LIMIT | [SQL basics](notes/02-sql-basics.md) | [Executed notebook](notebooks/01-sql-basics.ipynb) · [SQL](sql/practice/01-basics.sql) |
| Comparisons, AND/OR/NOT, BETWEEN, IN | [Operators](notes/03-operators.md) | [Executed notebook](notebooks/02-operators.ipynb) · [SQL](sql/practice/02-operators.sql) |
| LIKE, %, _, column/table aliases with AS | [Wildcards & Aliases](notes/04-wildcards-aliases.md) | [Executed notebook](notebooks/03-wildcards-aliases.ipynb) · [SQL](sql/practice/03-wildcards-aliases.sql) |

My [original MotherDuck queries](sql/original/) are preserved separately. The practice versions have clearer formatting, bounded previews, and English explanations. Some examples follow the instructor closely; they are learning exercises rather than an independent analytics project.

## A query that brought the pieces together

I combined different salary ranges for Data Engineers and Data Analysts, then added a location-or-remote condition. Parentheses matter here: the location condition must apply to both job groups.

```sql
SELECT job_id, job_title_short, job_location, salary_year_avg
FROM job_postings_fact
WHERE (
    (job_title_short = 'Data Engineer' AND salary_year_avg BETWEEN 75000 AND 100000)
    OR
    (job_title_short = 'Data Analyst' AND salary_year_avg BETWEEN 100000 AND 125000)
)
AND (job_location IN ('Bentonville, AR', 'San Diego, CA') OR job_work_from_home = TRUE)
ORDER BY salary_year_avg DESC, job_id
LIMIT 20;
```

The notebook explains this filter step by step. An empty result on the small offline extract is a valid result; it does not mean the complete course database has no matches.

## What the working environment looks like

The screenshots are actual MotherDuck captures, cropped to the application content with the pointer outside the captured area. The extract screenshot shows the query used to make the offline notebooks reproducible.

![MotherDuck SQL and actual course-data results](assets/screenshots/motherduck-course-extract.png)

The combined filter also runs against the full course database in MotherDuck. This screenshot shows a 20-row preview, so its results differ from the 500-row offline extract.

![Combined operator query and full-course preview](assets/screenshots/motherduck-operators.png)

## Run the notebooks

The notebooks include saved outputs and run without a MotherDuck account. They use DuckDB locally against a **500-row extract** of the course table, ordered by `job_id`. This is a small historical teaching extract, **not a representative sample or a current salary report**. Only seven of its rows have a non-null annual salary.

From an Anaconda Prompt, open this repository's folder and run:

```sh
python -m pip install -r requirements.txt
python scripts/verify.py
jupyter lab
```

Open a file in `notebooks/` and choose **Run → Run All Cells**. The Python setup only connects SQL to DuckDB; it is supporting code, not a claim that I have reached the bootcamp's Python chapters. See [data provenance](data/README.md) for the source and export query.

## Things I had to be careful about

- `DISTINCT` removes duplicate combinations of all selected columns.
- `BETWEEN 100000 AND 200000` includes both endpoints. Strict `>` and `<` do not.
- `NULL` is missing information. It is neither zero nor an empty string; `IS NULL` is the appropriate check.
- A preview's row limit is not the total number of matching rows. MotherDuck's “first 50k rows” message is a display cap.
- `job_location = 'Anywhere'` and `job_work_from_home = TRUE` check different attributes.
- `LIMIT` alone does not define a stable row order. The practice queries use explicit ordering where a repeatable preview helps.

## Latest practice: Wildcards & Aliases

I tried searching inside original job titles, matching one character with `_`, and giving results readable names with `AS`. The [new lesson](notes/04-wildcards-aliases.md) includes real MotherDuck screenshots and an executed offline notebook. I also checked why `IN` does not interpret wildcard patterns and why a simple title filter can still return a manager role.

![MotherDuck wildcard search and readable output aliases](assets/screenshots/motherduck-wildcards-aliases.jpg)

## Next in the course

Arithmetic operators and aggregate functions are the next SQL topics. Terminal basics, local DuckDB, VS Code, data modelling and joins come later. I'll add those after working through them. For now, the lifecycle diagrams are conceptual; no production pipeline is being claimed.

## Sources and reuse

- Luke Barousse: [video](https://www.youtube.com/watch?v=ol9_NnC9-cc), [SQL course repository](https://github.com/lukebarousse/SQL_Data_Engineering_Course), [course page](https://www.lukebarousse.com/sql-de).
- Notes are original English summaries based on the course transcript for the topics covered here; diagrams are original redrawings. The transcript and course slides are not redistributed.
- Query provenance is documented in [sql/original/README.md](sql/original/README.md). Additional checks and explanations were prepared with AI assistance and verified by executing the notebooks.
- The course data retains its source terms. No new blanket licence is applied to third-party data or course material.
