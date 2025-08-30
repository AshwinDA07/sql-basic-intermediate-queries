# SQL Project: Analyzing Employee Trends

This project analyzes employee trends using SQL on an HR dataset.

## 📂 Project Files

-   **Analyzing Employee Trends.csv** → Employee dataset containing
    demographic, job role, education, travel, and attrition details.
-   **SQL Project Github.sql** → SQL script with schema creation, data
    checks, and analysis queries.

## 🛠️ Steps Performed

### 1. Database & Table Setup

``` sql
CREATE DATABASE IF NOT EXISTS hr_database;
USE hr_database;

CREATE TABLE hr_data (
  emp_no INT PRIMARY KEY,
  gender VARCHAR(50),
  marital_status VARCHAR(50),
  age_band VARCHAR(50),
  age INT,
  department VARCHAR(50),
  education VARCHAR(50),
  education_field VARCHAR(50),
  job_role VARCHAR(50),
  business_travel VARCHAR(50),
  employee_count INT,
  attrition VARCHAR(50),
  attrition_label VARCHAR(50),
  job_satisfaction INT,
  active_employee TINYINT
);
```

### 2. Data Quality Checks

-   Row count & unique employees\
-   Null value detection\
-   Age range check

### 3. Analysis Queries

1.  Employee count per department\
2.  Employee distribution by business travel\
3.  Average age per department\
4.  Common job roles per department\
5.  Avg job satisfaction by education\
6.  Avg age per satisfaction level\
7.  Attrition rate per age band\
8.  Department-wise job satisfaction (frequent travelers)\
9.  Attrition rate by education × age band\
10. Top 3 education levels by satisfaction (frequent travelers)\
11. Highest job satisfaction age band among married employees

### 4. Key Insights (from full dataset)

-   **Largest Department**: R&D (\~961 employees in full dataset)\
-   **Highest Attrition**: Under 25 (\~39%)\
-   **Highest Satisfaction**: Sales Dept.\
-   **Lowest Satisfaction**: HR Dept.\
-   **Critical Risk Group**: Master's Degree + Under 25 (50% attrition
    rate)

## 🚀 How to Run

1.  Import `Analyzing Employee Trends.csv` into MySQL using
    Workbench/Table Data Import Wizard.\
2.  Execute `SQL Project Github.sql` step by step.\
3.  Use the queries to analyze employee demographics, attrition, and
    satisfaction.

## 📊 Possible Extensions

-   Build Power BI / Tableau dashboards\
-   Run predictive modeling on attrition\
-   Automate reports using stored procedures or views

------------------------------------------------------------------------

👤 **Author**: \[Your Name\]\
📌 *This project is for learning SQL data analysis and portfolio
demonstration on GitHub.*
