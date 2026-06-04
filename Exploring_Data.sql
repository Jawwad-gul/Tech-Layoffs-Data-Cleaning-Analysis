SELECT *
FROM layoffs_staging2
;




SELECT SUM(total_laid_off)
FROM layoffs_staging2
;


# Rolling SUM
WITH monthly_laid_off AS
(
SELECT SUBSTRING(`date`,1,7) as months, SUM(total_laid_off) as summed_laid_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY months
)
SELECT *, SUM(summed_laid_off) OVER(ORDER BY months) as rolling_total
FROM monthly_laid_off
;


# top 5 companies each year to have laid off most employees
WITH yearly_laid_offs AS 
(
SELECT company, YEAR(`date`) as years,total_laid_off
FROM layoffs_staging2
WHERE YEAR(`date`) IS NOT NULL 	
), yearly_laid_offs_in_order AS
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY years ORDER BY total_laid_off DESC) as `rank`
FROM yearly_laid_offs
)
SELECT *
FROM yearly_laid_offs_in_order
WHERE `rank` <=5
ORDER BY years
;

