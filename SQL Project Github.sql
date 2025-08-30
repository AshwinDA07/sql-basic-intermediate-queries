CREATE DATABASE IF NOT EXISTS hr_database;
USE hr_database;
DROP TABLE IF EXISTS hr_data;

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
 
DROP TABLE hr_data; 

SELECT emp_no, gender, age
FROM hr_data;

--- Quick data checks ---
SELECT count(*) AS total_rows, count(DISTINCT emp_no) AS unique_emp_no
FROM hr_data
;

--- Quick data checks ---
SELECT
  COUNT(age IS NULL) AS age_nulls,
  COUNT(department IS NULL OR department='') AS dept_nulls,
  COUNT(job_satisfaction IS NULL) AS sat_nulls
FROM hr_data;

SELECT MIN(age),max(age)
FROM hr_data;



--- SOME OPPERTATION ---
--- 1. Count the number of employees in each department---
SELECT department, COUNT(*) AS employee_count
FROM hr_data 
GROUP BY department
ORDER BY department
;

--- 2. Count the business_travel wise employees---
SELECT business_travel, COUNT(*) AS travel_07
FROM hr_data
GROUP BY business_travel
;

--- 3.(a).Calculate the average age for each department ---
SELECT department, AVG(age) AS department_avg_age
FROM hr_data
GROUP BY department
order by department_avg_age
;

--- (b).Calculate the average age for each department ---
SELECT department, ROUND(AVG(age),2) AS department_avg_age
FROM hr_data
GROUP BY department
ORDER BY department_avg_age
;

---- 4. Identify the most common job roles in each department ---
select department, job_role , count(*) AS role_counts
from hr_data
group by department, job_role
order by department, job_role DESC
;

--- 5. Calculate the average job satisfaction for each education level ---
select education, ROUND( AVG (job_satisfaction),2) AS avg_satisfy
from hr_data
group by education
order by avg_satisfy DESC
;

--- 6.Determine the average age for employees with different levels of job satisfaction ---
select  job_satisfaction, round(avg(age),2) AS Avg_age
from hr_data
group by job_satisfaction
order by job_satisfaction desc
;

--- 7. Calculate the attrition rate for each age band --
SELECT age_band, ROUND(SUM(attrition='Yes')/COUNT(*)*100,2) As Attrition_rate
FROM hr_data
GROUP BY age_band
ORDER BY age_band
;

--- 8. Identify the departments with the highest and lowest average job satisfaction ---
SELECT department, AVG(job_satisfaction) AS avg_satisfy
FROM hr_data
WHERE business_travel='Travel_Frequently'
group by department
;

--- 9. Find the age band with the highest attrition rate among employees with a specific education level---
SELECT education, age_band, sum(attrition='Yes')/count(*)*100 AS attrition_rate
from hr_data
group by education, age_band
order by attrition_rate desc
;

--- 10.Find the education level with the highest average job satisfaction among employees who travel frequently ---
SELECT education, avg(job_satisfaction) AS avg_satisfy
from hr_data
where business_travel= 'Travel_frequently' 
group by education
order by avg_satisfy desc
limit 3
;

--- 11. Identify the age band with the highest average job satisfaction among married employees ----
SELECT age_band, avg(job_satisfaction) AS avg_satify
from hr_data
where marital_status = 'Married'
group by age_band
order by avg_satify desc
;
