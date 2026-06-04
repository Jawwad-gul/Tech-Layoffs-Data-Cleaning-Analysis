-- Data Cleaning --

SELECt * 
FROM layoffs;

CREATE TABLE layoffs_staging
LIKE layoffs;

SELECT * 
FROM layoffs_staging
;


INSERT layoffs_staging
SELECT *
FROM layoffs;

-- 1- Remove Duplicates
-- 2- Standardize the Data
-- 3- NULL Values or Blank Values
-- 4- Remove any Columns 


WITH duplicate_cte AS 
(
SELECT *, ROW_NUMBER() OVER(
PARTITION BY company, location, industry,total_laid_off,
percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
FROM layoffs_staging
)
SELECT * 
FROM duplicate_cte 
WHERE row_num > 1
;

SELECT * FROM
layoffs_staging2
WHERE company = 'Casper'
;







CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



SELECT * 
FROM layoffs_staging2
;


INSERT INTO layoffs_staging2
SELECT *, ROW_NUMBER() OVER(
PARTITION BY company, location, industry,total_laid_off,
percentage_laid_off, `date`, stage, country, funds_raised_millions) AS row_num
FROM layoffs_staging
;


DELETE 
FROM layoffs_staging2
WHERE row_num > 1
;

# duplicates have been removed... how?
#first selected every column in the OVER() in PARTITION BY and then did ROW_NUMBER() on that one... what it does is that it only
# increments to next digit if the same exact row repeats itself... each and everything in tha row cuz we have selected all of the
# columns, it gave the duplicate ones the '2' in the row_num column... made it easy to identify them.. and then we deleted them
# through WHERE row_num > 1

 
