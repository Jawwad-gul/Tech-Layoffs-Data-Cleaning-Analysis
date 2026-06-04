-- STANDARDIZING THE DATA -- 
 SELECT *
 FROM layoffs_staging2
 ;
 
 UPDATE layoffs_staging2
 SET company = TRIM(company) # Noticed some whitespaces in the names
 ;
 
 # lets examine industry
 SELECT DISTINCT(industry)
 FROM layoffs_staging2
 ORDER BY 1;
 
 SELECT DISTINCT(industry)
 FROM layoffs_staging2
 where industry LIKE 'Crypto%';
 # noticed some industries are named Crypto Currenye while most are just Crypto gotta change that real quick
 
 UPDATE layoffs_staging2
 SET industry = 'Crypto'
 WHERE industry LIKE 'Crypto%'
 ;
 
 
 # Rest of it looks good, Now lets check location
 
 Select  DISTINCT location 
 FROM layoffs_staging2
 ORDER BY 1
 ;
 
 # Looks pretty good
 #Now lets look at country
  Select  DISTINCT country 
 FROM layoffs_staging2
 ORDER BY 1
 ;
 
 # One of the United Sates country has "." at the end. Lets look at it clearly
 SELECT country
 FROM layoffs_staging2
 WHERE country LIKE 'United States_'
 ;
 # Damn there are actually 4 of them
 
 UPDATE layoffs_staging2 
 SET country = 'United States'
 WHERE country LIKE 'United States_'
 ;# After this fix now upper query doesn't show any results.. Good
 
 
 
 # Alright now the next thing we have at our hand is date... in this dataset our date's type is text and its formatted poorly
 # gotta fix it... lets first take a look at it...
 
 SELECT `date`
 FROM layoffs_staging2;
 
 SELECT `date`,
 STR_TO_DATE(`date`,'%m/%d/%Y') as updated_date_format# month-day-year, standard syntax taken, but represents in year-month-day, ion know whats going on but i accept it
 FROM layoffs_staging2;
 
 # Alright this fix works, lets apply it
 UPDATE layoffs_staging2
 SET `date` = STR_TO_DATE(`date`,'%m/%d/%Y')
 ;
 # now running the query on 57 should display date in correct format
 
 
 # Alright now the format has been changed but the data type is still text... gotta alter that real quick
 
 ALTER TABLE layoffs_staging2
 MODIFY COLUMN `date` DATE
 ;
 