"""Execute a local SQL lesson and plot only the bundled historical sample."""

from pathlib import Path
import argparse
import sys

ROOT = Path(__file__).resolve().parent


def load_sample(connection):
    """Create a temporary SQL table from the local 500-row teaching extract.

    Parameters
    ----------
    connection : duckdb.DuckDBPyConnection
        Open in-memory connection that owns the temporary table.
    """
    connection.execute(
        "CREATE TEMP TABLE job_postings_fact AS SELECT * FROM read_csv_auto(?)",
        [str(ROOT / "data/job_postings_sample.csv")],
    )
    rows = connection.execute("SELECT COUNT(*) FROM job_postings_fact").fetchone()[0]
    if rows != 500:
        raise ValueError(f"Expected the historical 500-row extract, found {rows}")


def execute_lesson(connection):
    """Run each saved SQL statement and print its actual result table."""
    sql = (ROOT / "sql/practice/04-vscode-intro.sql").read_text(encoding="utf-8")
    for statement in connection.extract_statements(sql):
        frame = connection.execute(statement).fetchdf()
        print(frame.to_string(index=False), flush=True)


def plot_sample(connection, show=False):
    """Plot role counts in the teaching extract, without inferring population shares."""
    import matplotlib

    if not show:
        matplotlib.use("Agg")
    import matplotlib.pyplot as plt

    frame = connection.execute(
        "SELECT job_title_short, COUNT(*) AS rows FROM job_postings_fact GROUP BY 1 ORDER BY rows DESC, job_title_short"
    ).fetchdf()
    fig, ax = plt.subplots(figsize=(9, 5), layout="constrained")
    ax.barh(frame.job_title_short, frame.rows, color="#147D74")
    ax.invert_yaxis()
    ax.set(title="Roles in the historical 500-row teaching extract", xlabel="Sample rows")
    out = ROOT / "results"
    out.mkdir(exist_ok=True)
    fig.savefig(out / "sample_roles.png", dpi=140)
    if show:
        plt.show()
    else:
        plt.close(fig)


def main():
    """Check sample provenance, execute local SQL and optionally display its chart."""
    import duckdb

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--show", action="store_true")
    args = parser.parse_args()
    print("Python:", sys.executable, flush=True)
    with duckdb.connect(":memory:") as connection:
        load_sample(connection)
        execute_lesson(connection)
        plot_sample(connection, args.show)
    print("PASS: local sample SQL and chart", flush=True)


if __name__ == "__main__":
    main()
