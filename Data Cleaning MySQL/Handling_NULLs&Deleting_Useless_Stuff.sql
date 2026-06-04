-- Handling NULL values and removing useless columns --

SELECT t1.company,t1.industry, t2.industry
FROM layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company
    WHERE (t1.industry IS NULL OR t1.industry = '')
    AND (t2.industry IS NOT NULL OR t2.industry != '')
; 
# now this complex shii shows same companies which have and in some rows dont have industries... intention here is to fill the
# null/blank with the ones that are non-empty.
# Now lets try to update this SELECT to UPDATE

UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
	ON t1.company = t2.company
SET t1.industry = t2.industry
    WHERE (t1.industry IS NULL OR t1.industry = '')
    AND (t2.industry IS NOT NULL OR t2.industry != '')
;

# This doesn't work, I just foind out that i have to update these blanks to nulls first.. so lets do that real quick.

UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = ''
;

# Great, after doing this now the upper queries are doing there magic... alright so first always change blanks to null and then proceed
# still lets recheck even further

SELECT *
FROM layoffs_staging2
WHERE industry = '' OR industry IS NULL;
# there is still one left... seemed liked that company didn't have another one like it having industry populated. 

SELECT * 
FROM layoffs_staging2
WHERE company LIKE 'Bally%';
# this is the one... all of the others had a similar named company at the same location nearby..
#  so I populated their null industry fields with non-null indistry field of other ones



# Alright this is it for the NULL filling shii, there are some other columns which got lot of nulls like total and percentage laid
# off... but there is no way to populate them , we dont have enough data to do that... if we had total emplpoyees column of
# company we might have been able to do it... not in this case

# but the rows in which these both columns 1.total_laid_off 2.percentage_laid_offare null... those columns are useless to us. gotta delete em.


SELECT * 
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL
;


DELETE 
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL
;

# NOW there is one column lurking around at the end called row_num, which we created to delete the same entries now we dont need
# that so gotta delete that

ALTER TABLE layoffs_staging2
DROP COlUMN row_num
;
# good