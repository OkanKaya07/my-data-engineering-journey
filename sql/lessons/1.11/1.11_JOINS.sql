-- 1.11 | Joining tables
-- job_postings_fact holds one row per job; company_dim describes companies.
-- jpf and cd are short aliases. Qualify shared column names to avoid ambiguity.
-- ON links keys; matching a company_id does not mean matching a job_id.

-- My first preview: keep every job and attach its company when available.
-- Both * selections are useful for exploration, but repeat company_id.
-- Without ORDER BY, LIMIT 10 may show different jobs than the course video.
SELECT
    jpf.*,
    cd.*
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
LIMIT 10;

-- Choose just the columns I need and give the company name a clear heading.
-- ORDER BY makes this preview repeatable for the same database contents.
SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
ORDER BY jpf.job_id
LIMIT 10;

-- LEFT JOIN: all jobs survive, including jobs with no company match.
-- Missing right-side values become NULL; NULL means unknown/missing.
-- My original exploration had no LIMIT. This saved preview is bounded.
SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
ORDER BY jpf.job_id
LIMIT 10;

-- RIGHT JOIN: preserve every company, even one with no associated job.
-- Job fields would be NULL for an unmatched company.
SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM job_postings_fact AS jpf
RIGHT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
ORDER BY cd.company_id, jpf.job_id
LIMIT 10;

-- INNER JOIN: only matching jobs and companies survive.
-- Different join types can look identical when the data has no unmatched keys.
SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM job_postings_fact AS jpf
INNER JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
ORDER BY jpf.job_id
LIMIT 10;

-- FULL OUTER JOIN: preserve matches and unmatched rows from both tables.
-- A ten-row preview is not proof that no unmatched rows exist.
SELECT
    jpf.job_id,
    jpf.job_title_short,
    cd.company_id,
    cd.name AS company_name,
    jpf.job_location
FROM job_postings_fact AS jpf
FULL OUTER JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id
ORDER BY jpf.job_id, cd.company_id
LIMIT 10;

-- The bridge table contains job_id/skill_id pairs, not skill names.
SELECT
    *
FROM skills_job_dim
ORDER BY job_id, skill_id
LIMIT 10;

-- The dimension translates a skill_id into a readable skill name and type.
SELECT
    *
FROM skills_dim
ORDER BY skill_id
LIMIT 10;

-- First hop: attach skill IDs to jobs. A job may appear more than once.
-- I removed my commented sd.skills attempt: skills lives in skills_dim,
-- not in the bridge. The second join below supplies it.
SELECT
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
ORDER BY jpf.job_id, sjd.skill_id
LIMIT 10;

-- Second hop: follow job -> bridge -> skill to obtain skill names.
-- LEFT JOIN retains jobs with no recorded skill, with NULL skill fields.
SELECT
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
ORDER BY jpf.job_id, sjd.skill_id
LIMIT 10;

-- My unbounded version explores the same relationship over the full table.
-- I keep a bounded preview here; remove LIMIT deliberately if needed.
-- The result grain is now job/skill, so COUNT(*) would count pairs, not jobs.
SELECT
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
ORDER BY jpf.job_id, sjd.skill_id
LIMIT 20;

-- INNER JOIN across both hops keeps only jobs with a matching recorded skill.
-- No recorded skill does not prove a job requires no skills.
SELECT
    jpf.job_id,
    jpf.job_title_short,
    sjd.skill_id,
    sd.skills
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
ORDER BY jpf.job_id, sjd.skill_id
LIMIT 10;

-- Extra check: measure missing company matches instead of guessing from LIMIT.
SELECT
    COUNT(*) AS joined_rows,
    COUNT(DISTINCT jpf.job_id) AS distinct_jobs,
    COUNT(*) FILTER (WHERE cd.company_id IS NULL) AS jobs_without_company
FROM job_postings_fact AS jpf
LEFT JOIN company_dim AS cd
    ON jpf.company_id = cd.company_id;
