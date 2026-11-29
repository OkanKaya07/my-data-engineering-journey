# Original notebook queries

These SQL files preserve the rendered SQL text read from my existing **Basic Keywords** and **Operators** MotherDuck notebooks on 2026-11-27. The JSON captures in `evidence/` preserve the cell boundaries. The exercises follow Luke Barousse's bootcamp, so “my queries” means my saved practice, not exclusive authorship of the underlying exercise ideas.

The originals retain formatting, comments, DuckDB extensions and exploratory cells, including a generated `company_dim` preview. They are historical source material, not an offline run script. Unbounded queries may produce large results against the full course database. The `sql/practice/` versions and Jupyter notebooks are the bounded, explained versions to run locally.

The commented strict range in Operators cell 9 is not equivalent to BETWEEN at the endpoints; this is corrected in the learning notes rather than silently changing the original.


## Arithmetic and aggregate practice

`arithmetic-operators.sql` and `aggregate-functions.sql` preserve the cells read from my existing **1.5 Arithmetic Operators** and **1.6 Aggregate Functions** MotherDuck notebooks on 2026-11-29. Matching JSON files in `evidence/` preserve the cell boundaries. These originals use the full `data_jobs` source, including `salary_hour_avg` and `job_country`, which are absent from the offline extract. They are not intended to run unchanged against that extract. Selected read-only queries were executed in MotherDuck; screenshots distinguish cloud outputs from offline results.
