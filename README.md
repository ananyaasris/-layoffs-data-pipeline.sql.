# Layoffs Data Pipeline (Databricks + SQL)

A beginner data engineering project that cleans and models tech layoff data using SQL in Databricks.

## Dataset
Global AI & Tech Layoffs Dataset (2020-2026) from Kaggle, 1,850 records.

## Pipeline layers
- **Raw:** `layoffs_raw`, the CSV loaded as-is and never modified.
- **Staging:** `layoff_stag`, a copy used for checks.
- **Silver:** `layoffs_silver`, cleaned data with duplicates removed.
- **Gold:** `layoffs_gold_by_industry` and `layoffs_gold_by_year`, summary tables.

## Data quality checks
- Industry names: no inconsistent or blank values.
- Extra spaces in company, industry and country: 0 found.
- Duplicates: 12 company and date pairs found, all true duplicates.

## Results
- Rows in raw: 1,850
- Rows in silver: 1,838
- Duplicates removed: 12
- Duplicates remaining: 0
- Top industry: Fintech (142 events)
- Peak year: 2023

## Tools
SQL, Databricks, Data Cleaning, Data Quality Checks, Medallion Architecture

## Files
- `layoffs_queries.sql`: all queries in order
