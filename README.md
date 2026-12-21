# My Data Engineering Journey

I'm Okan, an Industrial Mathematics master's student at TU Dortmund. I'm following Luke Barousse's [Data Engineer Bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc) and keeping a record of what I try in MotherDuck.

This repository follows **my saved MotherDuck notebooks and local course practice**. Each notebook page has a short “What I learned” section, the SQL cells in their original order, English explanations and real screenshots from MotherDuck. I keep the column names on separate lines, the same way I write them in my notebooks.

## Data modelling, JOINs and execution order

My VS Code lessons **1.10, 1.11 and 1.12** now include English SQL comments, executed MotherDuck results and cursor-free screenshots showing the code and terminal together.

- [Read my explanations, table relationships and SQL processing diagram](docs/data-modelling-joins-execution.md).
- [Open the three SQL lesson files](sql/lessons) or [inspect the actual terminal output](results/sql-lessons).

![Data modelling code and terminal output in VS Code](assets/screenshots/sql-lessons/1.10-code-output.png)

## My notebooks

| Notebook | SQL cells | Number of saved cells |
| --- | --- | --- |
| [1.1 SQL & Database Setup](notebooks/01-sql-database-setup.md) | [SQL](sql/01-sql-database-setup.sql) | 2 |
| [1.2 Basic Keywords](notebooks/02-basic-keywords.md) | [SQL](sql/02-basic-keywords.sql) | 12 |
| [1.3 Operators](notebooks/03-operators.md) | [SQL](sql/03-operators.sql) | 12 |
| [1.4 Wildcards & Aliases](notebooks/04-wildcards-aliases.md) | [SQL](sql/04-wildcards-aliases.sql) | 4 |
| [1.5 Arithmetic Operators](notebooks/05-arithmetic-operators.md) | [SQL](sql/05-arithmetic-operators.sql) | 12 |
| [1.6 Aggregate Functions](notebooks/06-aggregate-functions.md) | [SQL](sql/06-aggregate-functions.sql) | 9 |

Start with a notebook page to read the query and its explanation together. The SQL files are copies of those same cells, not a second set of exercises. They use the course database selected as `data_jobs` in MotherDuck. Some saved exploration cells are unbounded; run one cell at a time rather than executing every file blindly.

## A few things that clicked

- `SELECT` chooses columns; `WHERE` keeps individual rows. `LIMIT` caps the preview rather than counting all matches.
- Parentheses help me make AND/OR filters say what I mean.
- `_` matches one character and `%` matches any number of characters in a LIKE pattern. `AS` changes a result heading.
- Arithmetic creates new values. A calculated salary band is a scenario, not the original advertised range.
- `COUNT(*)` and `COUNT(salary_year_avg)` differ when salaries are missing. `GROUP BY` creates summaries; `HAVING` filters those summaries.

![A query and its output in my MotherDuck notebook](assets/screenshots/motherduck-basic-keywords.png)

## Git Bash practice

Alongside SQL, I practised navigating folders, creating files and reading them from Git Bash. The [practice script](terminal/practice.sh) and [actual command output](terminal/session.txt) are saved separately from the MotherDuck notebooks.

## VS Code practice

I moved a small SQL exercise into VS Code, selected Git Bash for this workspace and configured a SQL-only selection shortcut. The [VS Code Intro notes](notes/08-vscode-intro.md) explain the setup, the query, and the difference between saving and executing SQL. They include actual screenshots and [saved DuckDB output](evidence/vscode-intro-local-output.txt).

MotherDuck currently rejects the cloud connection because the account trial ended. This lesson uses the existing historical local extract instead; no cloud result is claimed. Run `python scripts/run_vscode_intro.py` from the repository root to reproduce it.

## About the examples

These are course exercises and saved learning notes. Screenshots show actual queries run against the full **historical course database**; they are not current job-market or salary research. A visible result grid can be a preview rather than the full matching dataset. The public setup example leaves out the course share identifier.

The notes use the [course video](https://www.youtube.com/watch?v=ol9_NnC9-cc), its English transcript and my saved notebooks. [Luke’s SQL course repository](https://github.com/lukebarousse/SQL_Data_Engineering_Course) is the upstream reference. My notes were edited with AI assistance and checked against the saved SQL and observed results. No transcript, slides or full database dump is included.

## My own Conda environment

The independent Desktop folder and Conda environment are both named **My-Data-Engineering-Journey**. The environment is stored by Anaconda, while `environment.yml` is its portable recipe. It is separate from the six portfolio project environments.

Open this folder in VS Code, choose **Terminal → New Terminal** and run these commands from its root (Anaconda Prompt / a Conda-enabled terminal):

```bat
conda env create -f environment.yml
conda activate My-Data-Engineering-Journey
python run.py
python run.py --show
```

Create once; on future visits use only `conda activate My-Data-Engineering-Journey`. Use **Python: Select Interpreter** in the command palette to select this same environment. Confirm with `python -c "import sys; print(sys.executable)"`. A previously open terminal can still have another interpreter, so open a new one after selection.

`run.py` uses the Python DuckDB package directly, so the reproducible local exercise does not require the separate DuckDB executable, a MotherDuck account or an access token. It reads the bundled historical 500-row extract, executes the saved SQL lesson and plots role counts in that small extract. These are sample counts, not current job-market estimates. The earlier CLI lesson remains available and does require the DuckDB CLI on PATH. The Conda recipe's DuckDB version is pinned for reproducible local SQL; it does not change the separately installed CLI.

For the notebooks, run `jupyter lab` and select this environment's Python kernel. If Conda is not recognized in the VS Code terminal, run `conda init cmd.exe` in Anaconda Prompt and reopen the terminal (or `conda init bash` for Git Bash). Never publish tokens or `.env` files.

To update later: `conda env update -f environment.yml --prune`. To leave: `conda deactivate`.

## Environment check in VS Code

The terminal run below checked all seven independent environments.

![Project environment and successful terminal checks](docs/vscode-environment.png)

## My VS Code workflow

Open this project folder, select its named Conda interpreter, then activate the same environment in a new terminal. After pulling tooling changes, update the existing environment with `conda env update -f environment.yml --prune`.

- **Python + Pylance:** completions, function docstrings and basic type diagnostics.
- **Jupyter:** choose this environment as the kernel when using notebooks. Notebook dependencies remain separate from the Python script workflow.
- **Ruff:** format Python on save and check serious code errors. This starting rule set is deliberately narrow; it is not a full code-quality or data-quality audit.
- **SQLTools:** local SQL connections and result grids. SQLTools is configured to use Node.js from PATH (Node.js is installed on this computer; another computer needs a supported Node.js installation).
- **Rainbow CSV:** inspect CSV columns and saved reports.
- **Terminal → Run Task:** run the project, show its chart, check code, check formatting or format Python files. Tasks explicitly use this project's Conda environment.

From an activated terminal:

```bat
python -m ruff check .
python -m ruff format --check .
python run.py --show
```

`Format Python code` changes formatting; the check tasks only report results. Where tests already exist, use **Run existing tests** or the Testing sidebar. A successful code check does not replace checking the dataset or evaluating a model.

### Local database and Parquet practice

Run **Prepare local DuckDB and Parquet** (or `python scripts/prepare_local_data.py`). It reads the bundled historical 500-row CSV, checks row count and IDs, writes `data/local/job_postings_sample.parquet`, checks the Parquet round trip with PyArrow, and builds `data/local/learning.duckdb`. These local files are ignored by Git.

In the SQLTools sidebar, connect to **Local learning sample**, open `sql/practice/04-vscode-intro.sql`, and use **SQLTools Connection: Run Current Query**. On first connection, accept the driver's prompt to install the official DuckDB Node package. Wait until SQLTools reports **Connected** before running a query. If the driver was just installed, reload the window once before reconnecting. The saved profile is read-only and contains no cloud token. Disconnect SQLTools before rebuilding the database to avoid file locks. This driver uses its own DuckDB engine, which may differ from the pinned Python package; the Python runner remains the reproducibility reference.

The SQLTools SQLite driver is also installed for SQLite projects. MotherDuck remains optional: this workflow uses local data and does not change the cloud account or trial.

![Local DuckDB query results and a passing Ruff task in VS Code](docs/vscode-data-tools.png)
