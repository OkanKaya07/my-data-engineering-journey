"""Run the SQL lesson with the installed DuckDB CLI; no Python packages needed."""

from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
cli = shutil.which("duckdb")
if cli is None:
    raise SystemExit("Install the official DuckDB CLI and add it to PATH first.")
setup = (ROOT / "sql/setup/04-local-sample.sql").read_text(encoding="utf-8")
query = (ROOT / "sql/practice/04-vscode-intro.sql").read_text(encoding="utf-8")
version = subprocess.run(
    [cli, "-version"], capture_output=True, text=True, check=True
).stdout.strip()
run = subprocess.run(
    [cli, "-batch", "-echo"],
    input=".mode markdown\n" + setup + "\n" + query,
    cwd=ROOT,
    capture_output=True,
    text=True,
    encoding="utf-8",
    check=True,
)
report = (
    "VS CODE INTRO - ACTUAL DUCKDB CLI OUTPUT\n"
    "Data: bundled historical 500-row extract; not the full MotherDuck database.\n"
    "Runner: scripts/run_vscode_intro.py\nDuckDB: " + version + "\n\n" + run.stdout
)
out = ROOT / "evidence/vscode-intro-local-output.txt"
out.write_text(report, encoding="utf-8")
print(report)
print("Saved evidence/vscode-intro-local-output.txt")
