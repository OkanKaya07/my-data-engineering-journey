# My Data Engineering Journey

I'm Okan, an Industrial Mathematics master's student at TU Dortmund. This is my learning journal for Luke Barousse's [Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc): the queries I saved, what I understood from them, and the results I checked in MotherDuck and VS Code.

## Start here

| What would you like to do? | Open this |
| --- | --- |
| Follow my SQL learning in order | [Lesson index](#lesson-index) |
| Set up the project and run it yourself | [Conda environment and first run](docs/getting-started.md) |
| Understand table relationships, JOINs and query order | [Explanations and diagrams](docs/data-modelling-joins-execution.md) |
| See code beside actual results | [Screenshots by topic](docs/screenshots.md) |
| Use the editor, SQL tools and project tasks | [VS Code workflow](docs/vscode-workflow.md) |

The repository has two ways to practise: **MotherDuck lessons** use the full historical course database; the **local example** uses a bundled 500-row extract and works without an account or token. These are learning examples, not current job-market research.

## Lesson index

Start with a notes page to read the query and its explanation together. The SQL links open the corresponding saved queries.

| Topic | Notes and examples | SQL |
| --- | --- | --- |
| 1.1 SQL & database setup | [Database basics](notebooks/01-sql-database-setup.md) | [Queries](sql/01-sql-database-setup.sql) |
| 1.2 Basic keywords | [SELECT, WHERE, ORDER BY and LIMIT](notebooks/02-basic-keywords.md) | [Queries](sql/02-basic-keywords.sql) |
| 1.3 Operators | [Comparisons and combined filters](notebooks/03-operators.md) | [Queries](sql/03-operators.sql) |
| 1.4 Wildcards & aliases | [LIKE patterns and readable headings](notebooks/04-wildcards-aliases.md) | [Queries](sql/04-wildcards-aliases.sql) |
| 1.5 Arithmetic | [Calculations in a query](notebooks/05-arithmetic-operators.md) | [Queries](sql/05-arithmetic-operators.sql) |
| 1.6 Aggregate functions | [COUNT, GROUP BY and HAVING](notebooks/06-aggregate-functions.md) | [Queries](sql/06-aggregate-functions.sql) |
| 1.10 Data modelling | [Tables, keys and relationships](docs/data-modelling-joins-execution.md#110-understand-the-tables-first) | [Queries](sql/lessons/1.10/1.10_Data_Modelling.sql) |
| 1.11 JOINs | [Combining jobs, companies and skills](docs/data-modelling-joins-execution.md#111-choose-what-a-join-should-preserve) | [Queries](sql/lessons/1.11/1.11_JOINS.sql) |
| 1.12 Order of execution | [How a query reaches its result](docs/data-modelling-joins-execution.md#112-written-sql-and-logical-processing-are-different) | [Queries](sql/lessons/1.12/1.12_Order_Execution.sql) |

Alongside SQL: [Git Bash practice](terminal/practice.sh) · [Saved terminal session](terminal/session.txt) · [VS Code Intro](notes/08-vscode-intro.md) · [Executed notebook and chart](notebooks/04-vscode-results.ipynb).

The numbering follows my saved course files. Project #1 is not part of this update. Some early notebook cells are unbounded exploration: run them individually and read the comments first.

## Run the local example

Open this folder in VS Code and use a Conda-enabled terminal:

```sh
conda env create -f environment.yml
conda activate My-Data-Engineering-Journey
python run.py
python run.py --show
```

Create the environment once. On later visits, activate it and run the project. If it already exists, use `conda env update -f environment.yml --prune`. [The setup guide](docs/getting-started.md) explains every command, interpreter selection and how to open the saved chart.

![Project environment recipe and actual VS Code terminal run](docs/vscode-environment.png)

## Code, diagrams and results

The latest lessons include English comments, table relationships, a SQL processing diagram and screenshots of code beside real DuckDB CLI output.

[Read the walkthrough](docs/data-modelling-joins-execution.md) · [Browse saved outputs](results/sql-lessons) · [Open the screenshot gallery](docs/screenshots.md)

![SQL code and real DuckDB output in VS Code](assets/screenshots/sql-lessons/1.12-code-output.png)

## About these notes

I keep the column names on separate lines, as I write them in my MotherDuck notebooks. A result grid may only show a preview; it is not always the full query result. The local 500-row example cannot reproduce counts from the full cloud database.

The notes use the course video, its English transcript and my saved notebooks. [Luke's SQL course repository](https://github.com/lukebarousse/SQL_Data_Engineering_Course) is the upstream reference. My notes were edited with AI assistance and checked against the saved SQL and observed results. The full transcript and database are not redistributed. Tokens and local databases are excluded from Git.
