# VS Code Intro: keeping my SQL in files

Until now, most of my SQL practice was in MotherDuck notebooks. This lesson helped me separate three things: the editor stores my query, the terminal starts DuckDB, and DuckDB executes the SQL. Saving a `.sql` file alone does not run it.

These are my own learning notes based on the VS Code Intro chapter of [Luke Barousse's bootcamp](https://www.youtube.com/watch?v=ol9_NnC9-cc). The course transcript was used to check the scope. The next data-modelling chapter is not part of this page.

## What I set up

- Opened this repository as a folder in the installed Windows version of VS Code.
- Selected Git Bash as the workspace's default terminal profile.
- Saved [my SQL practice](../sql/practice/04-vscode-intro.sql) with each selected column on a separate line.
- Added a SQL-only `Shift+Enter` binding for **Terminal: Run Selected Text in Active Terminal**. It requires a selection, so it does not take over Python or notebook shortcuts. The [example binding](../evidence/sql-keybinding.example.json) is included for anyone repeating the setup.
- Ran the lesson against the bundled historical 500-row extract using the installed DuckDB CLI. The [actual output](../evidence/vscode-intro-local-output.txt) is saved separately from the query.

## First check: a query without a table

```sql
SELECT 42 AS answer;
```

`SELECT` returns a value; `AS answer` gives the result a readable heading. The output is one row containing `42`. This is useful because I can check the editor-to-database workflow before worrying about data loading.

## My next query

```sql
SELECT
    job_id,
    job_title_short,
    job_location,
    job_via
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
ORDER BY job_id
LIMIT 5;
```

I selected familiar columns rather than introducing a new analysis. `WHERE` keeps Data Analyst rows, `ORDER BY` makes the preview repeatable, and `LIMIT` keeps it short. These five rows are not a count of all analyst jobs or evidence about the current job market.

## Repeat it in VS Code and Git Bash

1. Install [VS Code](https://code.visualstudio.com/), [Git for Windows](https://git-scm.com/downloads/win), and the [DuckDB CLI](https://duckdb.org/docs/stable/clients/cli/overview). They were already installed on my computer.
2. Open this repository with **File → Open Folder**. Review the files before choosing Workspace Trust yourself.
3. Use **Terminal → Select Default Profile → Git Bash**, then open a fresh terminal. The workspace settings already select Git Bash here.
4. From the repository root, start a local session:

   ```bash
   duckdb
   ```

5. At DuckDB's `D` prompt, load the small course extract:

   ```text
   .read sql/setup/04-local-sample.sql
   ```

6. Open `sql/practice/04-vscode-intro.sql`, save it with `Ctrl+S`, and select one complete statement including its semicolon.
7. Open **Preferences: Open Keyboard Shortcuts (JSON)** and merge the supplied example into your existing array. Then use `Shift+Enter` to send the selection to the **active DuckDB terminal**.
8. Alternatively, at the `D` prompt, run the whole lesson:

   ```text
   .read sql/practice/04-vscode-intro.sql
   ```

The shortcut sends text; it does not choose a database or start DuckDB. If Bash is still the active prompt, SQL will be interpreted as shell input and fail. I need to check the prompt before running a selection. The temporary table also disappears when that DuckDB session closes, so I reload the setup in a new session.

## A repeatable check without interactive typing

From the repository root:

```bash
python scripts/run_vscode_intro.py
```

This small supporting Python script calls the real DuckDB CLI, runs the same SQL, prints the output and saves it in `evidence/`. It uses Python's standard library only. It is an alternative verification route, not a new Python course lesson. With the Microsoft Python and Python Debugger extensions and a selected Python interpreter, the supplied VS Code launch configuration runs it in the Debug Console with `F5`.

After approving Workspace Trust manually, I also ran the supplied launch configuration with F5 in VS Code. The Debug Console displayed the expected five analyst rows and the saved-output confirmation. The interactive Shift+Enter terminal selection workflow is configured but has not been verified.

## MotherDuck: the connection limit I encountered

I also tried the existing `md:data_jobs` connection. MotherDuck rejected it because the account's trial had ended and an administrator must select a plan. I did not change the account plan. The results on this page therefore come from **local DuckDB**, not a successful cloud run. See the [extract provenance](../data/README.md) for what the bundled data contains.

The course also discusses `motherduck_token` and Bash startup files. A session variable lasts only for that shell; `.bashrc` can load settings for interactive Bash sessions, while login shells read `.bash_profile` and may need to source `.bashrc`. I did not create a new token or put an existing token into this repository. I also avoided printing it for a screenshot.

If cloud access is restored, the course connection is:

```bash
duckdb md:data_jobs
```

Use the SQL query against the course table directly; do not load the temporary local sample on top of it. Account access and the shared course database must both be available.

## What I want to remember

- VS Code is the editor; DuckDB is the database engine. A database client such as DBeaver is another way to work with databases.
- The Explorer shows files, Search finds text, and Source Control shows Git changes.
- `Ctrl+Shift+P` opens the command palette. `Ctrl+S` saves a file. The terminal shortcut can vary with keyboard layout, so the Terminal menu is a useful fallback.
- A `.sql` extension enables SQL highlighting; it does not establish a connection.
- Copilot is optional. I want to try writing a query myself before asking AI to explain an error.
- A working local database does not prove that MotherDuck authentication or account access works.

## Screenshots

The captures below show the actual local VS Code workspace. The saved CLI output identifies the runner and dataset; it is not presented as output from a successful cloud connection.

![SQL file in VS Code](../assets/screenshots/vscode-intro-editor.png)

![DuckDB execution output displayed in VS Code](../assets/screenshots/vscode-intro-output.png)

![SQL executed from VS Code with actual Debug Console results](../assets/screenshots/vscode-intro-debug-console.png)

## Saving my work to GitHub from VS Code

For this update I used VS Code's Source Control interface. **Stage Changes** corresponds to `git add`, **Commit** records the staged changes, and **Push** sends the commit to GitHub. These are GUI actions, not commands typed in the integrated terminal. The earlier SQL lesson commits were uploaded through an external command tool.

My sequence is: review the changed files, stage only the intended files, write a message describing the change, commit, and push. A saved file is not automatically committed, and a local commit is not automatically on GitHub.

![Reviewing and staging the lesson in VS Code Source Control](../assets/screenshots/vscode-source-control.png)

![After committing and pushing from VS Code: clean changes and the commit graph](../assets/screenshots/vscode-git-pushed.png)
