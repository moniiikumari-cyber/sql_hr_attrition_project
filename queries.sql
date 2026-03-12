--Query 1 — Total Employees
SELECT COUNT(*) AS total_employees FROM employees;

--Query 2 - Attrition_count
SELECT COUNT(*) AS attrition_count
FROM employees
WHERE attrition = 'Yes';


--Query 3 — Attrition Rate (%)
SELECT 
    ROUND(
        (SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2
    ) AS attrition_rate
FROM employees;


--Query 4 — Average Salary per Department
SELECT 
    department,
    AVG(salary) AS avg_salary
FROM employees
GROUP BY department;


--Query 5 — Highest Paying Job Roles
SELECT 
    job_role,
    MAX(salary) AS max_salary
FROM employees
GROUP BY job_role
ORDER BY max_salary DESC;


--Query 6 — Hiring Trend (Employees Joined Per Year)
SELECT 
    YEAR(join_date) AS join_year,
    COUNT(*) AS employees_joined
FROM employees
GROUP BY YEAR(join_date)
ORDER BY join_year;



--Query 7 — Department-wise Attrition
SELECT 
    department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) AS attrition_count
FROM employees
GROUP BY department;