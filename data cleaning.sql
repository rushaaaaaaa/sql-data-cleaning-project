-- LAYOFFS DATA CLEANING PROJECT (MYSQL)


-- View raw data
SELECT * FROM layoffs;


-- 1. CREATE STAGING TABLE


CREATE TABLE layoffs_staging
LIKE layoffs;

INSERT INTO layoffs_staging
SELECT * FROM layoffs;


-- 2. REMOVE DUPLICATES

CREATE TABLE layoffs_staging2 AS
SELECT *,
       ROW_NUMBER() OVER(
           PARTITION BY company, location, industry,
                        total_laid_off, percentage_laid_off,
                        `date`, stage, country,
                        funds_raised_millions
       ) AS row_num
FROM layoffs_staging;

DELETE FROM layoffs_staging2
WHERE row_num > 1;

-- 3. STANDARDIZE DATA

-- Clean company names
UPDATE layoffs_staging2
SET company = TRIM(company);

-- Standardize industry
UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

-- Clean country values
UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';

-- Convert date format
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;


-- 4. HANDLE NULL VALUES

-- Convert blanks to NULL
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

-- Fill missing industry using same company
UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
    ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
  AND t2.industry IS NOT NULL;

-- Remove rows with no useful data
DELETE FROM layoffs_staging2
WHERE total_laid_off IS NULL
  AND percentage_laid_off IS NULL;

-- 5. FINAL CLEAN DATA

SELECT * FROM layoffs_staging2;