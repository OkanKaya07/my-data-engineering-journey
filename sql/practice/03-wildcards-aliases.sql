-- Exact text first
-- I started with a comparison I already knew. Without a wildcard, LIKE checks the complete text, just as equality does in this example.
SELECT
  'Columbus, OH' = 'Columbus, OH' AS equality_match,
  'Columbus, OH' LIKE 'Columbus, OH' AS like_match,
  'Senior Data Analyst' LIKE 'Data Analyst' AS bare_pattern;

-- What percent can match
-- These are invented strings, not job records. I used them to see that % can stand for no characters, one character, or several characters. The surrounding text still has to match.
SELECT title,
       title LIKE '%Analyst%' AS contains_analyst,
       title LIKE 'Data%' AS starts_with_data,
       title LIKE '%Analyst' AS ends_with_analyst
FROM (VALUES
  ('Analyst'),
  ('Data Analyst'),
  ('Senior Data Analyst'),
  ('Data Analyst Intern'),
  ('Data Engineer')
) AS examples(title)
ORDER BY title;

-- One underscore means one character
-- I changed only the separator in these synthetic titles. Data_Engineer accepts a space or a hyphen, but not zero characters or two spaces. An underscore does not mean an optional space.
SELECT title,
       title LIKE 'Data_Engineer' AS one_character,
       title LIKE 'Data%Engineer' AS any_length
FROM (VALUES
  ('DataEngineer'),
  ('Data Engineer'),
  ('Data-Engineer'),
  ('Data  Engineer')
) AS examples(title)
ORDER BY title;

-- Use underscores on locations
-- This is the course-style city exercise. Two underscores mean two characters after the comma and space. The offline extract may have no Columbus rows; the MotherDuck screenshot uses the complete course table and shows actual matches.
-- Each underscore matches exactly one character.
-- Here two underscores stand for a two-character state code.
SELECT job_id, job_title, job_location
FROM job_postings_fact
WHERE job_location LIKE 'Columbus, __'
ORDER BY job_id
LIMIT 10;

-- Search the original job title
-- I searched job_title for the phrase Data Analyst anywhere in the text. This is different from filtering the cleaned job_title_short category. The surrounding % signs let longer titles match.
-- Percent can match zero, one, or many characters.
-- This searches the original title, not the cleaned role category.
SELECT job_id, job_title, job_title_short, job_location
FROM job_postings_fact
WHERE job_title LIKE '%Data Analyst%'
ORDER BY job_id
LIMIT 10;

-- Rename the output columns and shorten the table name
-- I used AS to give the result readable headings. The table alias j lets me qualify each source column. Neither kind of alias changes the stored table or column names.
SELECT j.job_id AS id, j.job_title AS original_title, j.job_location AS location, j.job_via AS platform FROM job_postings_fact AS j WHERE j.job_title LIKE '%Data Analyst%' ORDER BY j.job_id LIMIT 10;

-- Read a query without AS
-- The lesson also shows that AS can be omitted in these aliases. I tried the shorter syntax, but I prefer writing AS because the renaming is easier to notice.
SELECT j.job_id id,
       j.job_title original_title
FROM job_postings_fact j
WHERE j.job_title LIKE '%Data Analyst%'
ORDER BY j.job_id
LIMIT 5;

-- Why IN is different
-- I kept this small synthetic check beside the working query. IN compares complete values; it does not interpret the percent characters as patterns. Each alternative pattern needs its own LIKE condition here.
SELECT
  'Data Engineer' IN ('%Data%', '%Software%') AS in_with_patterns,
  ('Data Engineer' LIKE '%Data%' OR
   'Data Engineer' LIKE '%Software%') AS like_with_or;

-- Combine the lesson concepts
-- I grouped the Data-or-Software condition, required Engineer, and excluded two senior-related text patterns. The chosen letter case matters. This is a rough title filter, not a reliable check that a vacancy suits a student.
-- Lesson-style title filter: group the OR conditions first.
-- LIKE is case-sensitive here, so these patterns use title case.
SELECT job_id AS id, job_title AS title,
       job_location AS location, job_via AS platform
FROM job_postings_fact
WHERE (job_title LIKE '%Data%' OR job_title LIKE '%Software%')
  AND job_title LIKE '%Engineer%'
  AND NOT (job_title LIKE '%Senior%' OR job_title LIKE '%Sr%')
ORDER BY job_id
LIMIT 10;

-- Extra check: letter case
-- This is additional DuckDB practice, separate from the transcript examples. I ran the same check in MotherDuck: LIKE gave true then false, while ILIKE matched the lowercase pattern too.
-- I checked case handling before searching job titles.
SELECT
  'Data Analyst' LIKE '%Analyst%' AS same_case,
  'Data Analyst' LIKE '%analyst%' AS different_case,
  'Data Analyst' ILIKE '%analyst%' AS ignore_case;

-- Extra check: the case-insensitive version
-- I reused the grouped query with ILIKE so uppercase titles are not silently missed. This still has the same limitations as the original title-based seniority filter.
-- Extra DuckDB check: ILIKE also handles different letter cases.
-- A title filter is only a first pass, not proof of entry-level eligibility.
SELECT job_id AS id, job_title AS title,
       job_location AS location, job_via AS platform
FROM job_postings_fact
WHERE (job_title ILIKE '%data%' OR job_title ILIKE '%software%')
  AND job_title ILIKE '%engineer%'
  AND NOT (job_title ILIKE '%senior%' OR job_title ILIKE '%sr%')
ORDER BY job_id
LIMIT 10;

-- Extra check: where the title filter breaks down
-- These titles are synthetic. A manager title can pass, and the broad %sr% pattern also catches SRE. A missing title produces unknown, not true. I would still read the full posting before deciding whether to apply.
SELECT title,
       ((title ILIKE '%data%' OR title ILIKE '%software%')
        AND title ILIKE '%engineer%'
        AND NOT (title ILIKE '%senior%' OR title ILIKE '%sr%')) AS passes_text_filter
FROM (VALUES
  ('Data Engineer'),
  ('Senior Data Engineer'),
  ('Data Engineering Manager'),
  ('Software Engineer - SRE'),
  (NULL)
) AS examples(title)
ORDER BY title NULLS LAST;
