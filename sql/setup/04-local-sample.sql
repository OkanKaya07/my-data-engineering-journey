-- Start DuckDB from the repository root before reading this file.
CREATE OR REPLACE TEMP TABLE job_postings_fact AS
SELECT * FROM read_csv_auto('data/job_postings_sample.csv');
