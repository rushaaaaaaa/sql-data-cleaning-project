#  SQL Data Cleaning Project - Layoffs Dataset

##  Project Overview
This project focuses on cleaning and transforming a raw layoffs dataset using MySQL.  
The goal is to convert messy, unstructured data into a clean dataset ready for analysis.

This is a beginner-level data analytics portfolio project demonstrating SQL data cleaning skills.

---

##  Dataset Description
The dataset contains information about company layoffs, including:

- Company name  
- Location  
- Industry  
- Total employees laid off  
- Percentage laid off  
- Date of layoff  
- Company stage  
- Country  
- Funds raised  

---

##  Objectives
The main goals of this project are:

- Remove duplicate records  
- Standardize inconsistent data  
- Handle missing and blank values  
- Fix incorrect data formats  
- Remove unnecessary rows and columns  
- Prepare data for analysis (EDA)

---

## Data Cleaning Process

### 1. Create a Staging Table
A copy of the raw dataset was created to preserve original data.

### 2. Remove Duplicates
Duplicates were identified using the `ROW_NUMBER()` window function and removed.

### 3. Standardize Data
- Trimmed extra spaces in company names  
- Standardized industry values (e.g., Crypto)  
- Cleaned country names (removed extra punctuation)  
- Converted date column into proper DATE format  

### 4. Handle Missing Values
- Converted blank values into NULL  
- Filled missing industry values using data from the same company  
- Removed rows with no meaningful information  

### 5. Final Cleanup
- Dropped helper columns used during cleaning  
- Prepared final dataset for analysis  

---

##  Tools & Technologies
- MySQL  
- SQL Window Functions  
- CTEs (Common Table Expressions)  
- JOINs  
- Data Cleaning Techniques  

---

##  Key SQL Concepts Used
- `ROW_NUMBER()`  
- `PARTITION BY`  
- CTE (`WITH` clause)  
- `UPDATE` and `DELETE`  
- `ALTER TABLE`  
- `STR_TO_DATE()`  
- `TRIM()`  
- `JOIN`  

---

##  Outcome
A clean and structured dataset that can now be used for exploratory data analysis (EDA), including:

- Company-wise layoffs  
- Industry trends  
- Country-wise layoffs  
- Time-based analysis  

---

## Next Steps
The next phase of this project is **Exploratory Data Analysis (EDA)** using:
- `GROUP BY`
- Aggregate functions (`SUM`, `COUNT`, `AVG`)
- Window functions
- Trend analysis

