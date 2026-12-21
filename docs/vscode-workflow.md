# Working in VS Code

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

![Local DuckDB query results and a passing Ruff task in VS Code](vscode-data-tools.png)

[Environment setup](getting-started.md) · [Lesson index](../README.md#lesson-index) · [Screenshot gallery](screenshots.md)
