# Set up the project in VS Code

[Lesson index](../README.md#lesson-index) · [VS Code workflow](vscode-workflow.md) · [Screenshots](screenshots.md)

## 1. Open the project folder

Clone or download this repository, then use **File → Open Folder** in VS Code. Open the folder containing `environment.yml` and `run.py`. Run the commands below from that folder. Install Anaconda or Miniconda first if Conda is not installed.

## 2. Create the Conda environment once

The recipe follows the same layout as my PDE projects: a project name, the `conda-forge` channel and a direct dependency list. The packages here are for SQL, notebooks and data analysis. PyArrow uses the official Python wheel in the small pip section to avoid a Windows DLL conflict encountered with the Conda build. Conda stores the installed environment separately; the YAML file stays in the project so someone else can recreate it.

Open **Terminal → New Terminal** and run:

```sh
conda env create -f environment.yml
conda activate My-Data-Engineering-Journey
```

`env create` reads the package recipe and installs a separate environment. `activate` makes this terminal use that environment's Python and packages. If it already exists, update it instead of creating it again:

```sh
conda env update -f environment.yml --prune
conda activate My-Data-Engineering-Journey
```

`--prune` removes Conda packages no longer required by the recipe. Use these commands for this project's named environment. On future visits, activation is enough unless the recipe changed.

In Git Bash, Conda may need initializing once. Run `conda init bash` from Anaconda Prompt, then close and reopen the VS Code terminal. For a Command Prompt terminal use `conda init cmd.exe`.

## 3. Select the same Python in VS Code

Press **Ctrl+Shift+P → Python: Select Interpreter** and choose **My-Data-Engineering-Journey**. The editor's interpreter and an existing terminal can differ, so also activate the environment in the terminal. Check the actual Python path:

```sh
python -c "import sys; print(sys.executable)"
```

The path should contain `envs/My-Data-Engineering-Journey` (with backslashes on Windows).

## 4. Run the local SQL example and show its chart

```sh
python run.py
python run.py --show
```

The first command reads the bundled historical 500-row CSV, runs SQL through the Python DuckDB package and saves the results and chart. The second also opens the chart in a window. Open `results/sample_roles.png` in VS Code to inspect the saved image. [Read about the sample](../data/README.md) before interpreting the counts.

![Environment YAML and activated terminal run in VS Code](vscode-environment.png)

This local exercise needs no MotherDuck account or token. `python-duckdb` is the Conda package for the Python import; the separate DuckDB CLI has its own installation and version.

## 5. Run the full course lessons in DuckDB

Use this route if you have the course database available in MotherDuck and the DuckDB CLI installed. Authenticate privately; never put tokens in SQL, screenshots or Git.

```sh
duckdb md:data_jobs
```

Inside DuckDB:

```text
.maxrows 12
.read sql/lessons/1.10/1.10_Data_Modelling.sql
.read sql/lessons/1.11/1.11_JOINS.sql
.read sql/lessons/1.12/1.12_Order_Execution.sql
.quit
```

The `.read` paths are relative to the repository root. `.maxrows` limits the displayed preview; SQL `LIMIT` changes the result itself. These files were run against the full course database; the local extract does not contain all four tables.

## Notebooks and local data tools

Run `jupyter lab` in the activated environment, or open a notebook in VS Code and select the same environment as its kernel. For SQLTools, Parquet preparation and the available editor tasks, follow the [VS Code workflow](vscode-workflow.md).

To leave the environment:

```sh
conda deactivate
```
