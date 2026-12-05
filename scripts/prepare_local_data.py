"""Prepare a local DuckDB database and Parquet file from the historical course sample."""

from pathlib import Path

import duckdb
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]


def prepare_data(source: Path, output: Path) -> int:
    """Validate the known teaching sample before writing local SQL and Parquet copies.

    The source is intentionally restricted to the bundled 500-row sample. No cloud
    service or credentials are required. Disconnect SQLTools before rerunning this
    function: DuckDB allows one writer at a time for a database file.
    """
    frame = pd.read_csv(source).convert_dtypes()
    required = {"job_id", "job_title_short", "job_title", "salary_year_avg"}
    if len(frame) != 500 or not required.issubset(frame.columns):
        raise ValueError("Expected the bundled 500-row sample and its job columns.")
    if frame["job_id"].isna().any() or frame["job_id"].duplicated().any():
        raise ValueError("Sample job IDs must be present and unique.")

    output.mkdir(parents=True, exist_ok=True)
    parquet = output / "job_postings_sample.parquet"
    temporary = output / "job_postings_sample.parquet.tmp"
    try:
        frame.to_parquet(temporary, engine="pyarrow", index=False)
        restored = pd.read_parquet(temporary, engine="pyarrow").convert_dtypes()
        pd.testing.assert_frame_equal(frame, restored)
        temporary.replace(parquet)
    finally:
        temporary.unlink(missing_ok=True)

    database = output / "learning.duckdb"
    with duckdb.connect(str(database)) as connection:
        connection.execute(
            "CREATE OR REPLACE TABLE job_postings_fact AS SELECT * FROM read_parquet(?)",
            [str(parquet)],
        )
        rows = connection.execute("SELECT COUNT(*) FROM job_postings_fact").fetchone()[0]
        if rows != len(frame):
            raise ValueError("DuckDB row count differs from the validated Parquet file.")

    print(f"Validated {rows} historical sample rows; Parquet round trip matches the CSV.")
    print(f"Local database: {database}")
    print(f"Parquet file: {parquet}")
    return rows


if __name__ == "__main__":
    prepare_data(ROOT / "data/job_postings_sample.csv", ROOT / "data/local")
