# Tech Layoffs Data Cleaning & Analysis (MySQL)

A hands-on MySQL project focused on cleaning and exploring a real-world tech layoffs dataset. Built to practice industry-standard SQL data cleaning techniques and exploratory analysis using window functions and CTEs.

---

## Dataset

- **Source:** [Alex The Analyst](https://github.com/AlexTheAnalyst/MySQL-YouTube-Series/blob/main/layoffs.csv) — used for learning purposes
- **File:** `layoffs.csv`
- **Description:** Global tech company layoffs data including company name, industry, location, total laid off, percentage laid off, funding stage, and date

---

## Project Structure

```
Project/
├── Data Cleaning MySQL/
│   ├── Removing_duplicates.sql         # Duplicate detection and removal
│   ├── Standardizing_Data.sql          # Text normalization, date formatting
│   └── Handling_NULLs&Deleting_Useless_Stuff.sql  # NULL handling, column cleanup
├── Exploring_Data.sql                  # EDA queries
└── layoffs.csv                         # Raw dataset
```

---

## Data Cleaning Pipeline

The cleaning was done in 4 systematic steps:

### 1. Remove Duplicates
- Created a staging table to preserve raw data
- Used `ROW_NUMBER()` with `PARTITION BY` across all columns to flag exact duplicate rows
- Deleted rows where `row_num > 1`

### 2. Standardize Data
- Trimmed leading/trailing whitespace from company names
- Unified inconsistent industry labels (e.g., `Crypto Currency` → `Crypto`)
- Fixed country name inconsistencies (e.g., `United States.` → `United States`)
- Converted `date` column from TEXT to proper `DATE` type using `STR_TO_DATE()`

### 3. Handle NULL Values
- Used a self-JOIN to populate missing `industry` values from matching company rows
- Converted blank strings to `NULL` before applying the join (critical ordering step)
- Deleted rows where both `total_laid_off` and `percentage_laid_off` were NULL (no analytical value)

### 4. Remove Useless Columns
- Dropped the helper `row_num` column after deduplication was complete

---

## Exploratory Analysis

Key queries in `Exploring_Data.sql`:

- **Total layoffs** across the entire dataset
- **Rolling monthly total** using window function `SUM() OVER(ORDER BY months)`
- **Top 5 companies per year** with most layoffs using nested CTEs + `ROW_NUMBER() OVER(PARTITION BY years)`

---

## Key SQL Concepts Used

- `CTEs` (Common Table Expressions)
- `Window Functions` — `ROW_NUMBER()`, `SUM() OVER()`
- `PARTITION BY` for grouping within windows
- Self-`JOIN` for NULL imputation
- `STR_TO_DATE()` and `ALTER TABLE MODIFY COLUMN` for type conversion
- Staging tables to protect raw data

---

## How to Run

1. Import `layoffs.csv` into MySQL as table `layoffs`
2. Run scripts in this order:
   - `Removing_duplicates.sql`
   - `Standardizing_Data.sql`
   - `Handling_NULLs&Deleting_Useless_Stuff.sql`
   - `Exploring_Data.sql`

---

## Author

**Muhammad Jawwad Gul**  
[GitHub](https://github.com/Jawwad-gul) | [LinkedIn](linkedin.com/in/muhammad-jawwad-gul)
