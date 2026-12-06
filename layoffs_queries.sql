-- 1. Staging copy (raw stays untouched)
CREATE OR REPLACE TABLE layoff_stag AS
SELECT * FROM layoffs_raw;

-- 2. Quality check: industry names
SELECT industry, COUNT(*) AS n
FROM layoff_stag
GROUP BY industry
ORDER BY industry;

-- 3. Quality check: extra spaces
SELECT COUNT(*) AS rows_with_extra_spaces
FROM layoff_stag
WHERE industry <> TRIM(industry)
   OR company <> TRIM(company)
   OR hq_country <> TRIM(hq_country);

-- 4. Quality check: duplicates
SELECT company, date_announced, COUNT(*) AS n
FROM layoff_stag
GROUP BY company, date_announced
HAVING COUNT(*) > 1
ORDER BY n DESC;

-- 5. Silver table: keep one row per company and date
CREATE OR REPLACE TABLE layoffs_silver AS
SELECT * EXCEPT (rn)
FROM (
  SELECT *,
    ROW_NUMBER() OVER (
      PARTITION BY company, date_announced
      ORDER BY event_id
    ) AS rn
  FROM layoff_stag
)
WHERE rn = 1;

-- 6. Proof: no duplicates left in silver
SELECT company, date_announced, COUNT(*) AS n
FROM layoffs_silver
GROUP BY company, date_announced
HAVING COUNT(*) > 1;

-- 7. Gold table: layoffs by industry
CREATE OR REPLACE TABLE layoffs_gold_by_industry AS
SELECT industry, COUNT(*) AS layoff_events
FROM layoffs_silver
GROUP BY industry
ORDER BY layoff_events DESC;

-- 8. Gold table: layoffs by year
CREATE OR REPLACE TABLE layoffs_gold_by_year AS
SELECT year(date_announced) AS layoff_year, COUNT(*) AS layoff_events
FROM layoffs_silver
GROUP BY year(date_announced)
ORDER BY layoff_year;
