
-- HR ANALYTICS USING MYSQL
-- Database: my_new_project

USE my_new_project;

-- 1. View all employees
SELECT * FROM employees;

-- 2. Count employees in each department
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;

-- 3. Average salary by department
SELECT department, AVG(monthly_salary) AS average_salary
FROM employees
GROUP BY department;

-- 4. Find employees who left the company
SELECT * FROM employees
WHERE attrition = 'Yes';

-- 5. Calculate overall attrition rate
SELECT ROUND(SUM(attrition = 'Yes') / COUNT(*) * 100, 2) AS attrition_rate
FROM employees;

-- 6. Analyze overtime and attrition
SELECT overtime, attrition, COUNT(*) AS total_employees
FROM employees
GROUP BY overtime, attrition;

-- 7. Find the highest-paid employee
SELECT employee_name, monthly_salary
FROM employees
ORDER BY monthly_salary DESC
LIMIT 1;

-- 8. Find employees earning above 35000
SELECT employee_name, department, monthly_salary
FROM employees
WHERE monthly_salary > 35000;

-- 9. Calculate total monthly salary expense
SELECT SUM(monthly_salary) AS total_monthly_salary
FROM employees;

-- 10. Calculate average employee age
SELECT AVG(age) AS average_age
FROM employees;

-- 11. Count employees by job role
SELECT job_role, COUNT(*) AS total_employees
FROM employees
GROUP BY job_role;

-- 12. Find employees with more than 3 years of experience
SELECT employee_name, department, years_at_company
FROM employees
WHERE years_at_company > 3;

-- 13. Find the lowest-paid employee
SELECT employee_name, department, monthly_salary
FROM employees
ORDER BY monthly_salary ASC
LIMIT 1;

-- 14. Find highest salary in each department
SELECT department, MAX(monthly_salary) AS highest_salary
FROM employees
GROUP BY department;

-- 15. Find lowest salary in each department
SELECT department, MIN(monthly_salary) AS lowest_salary
FROM employees
GROUP BY department;

-- 16. Count employees by department and attrition
SELECT department, attrition, COUNT(*) AS total_employees
FROM employees
GROUP BY department, attrition;

-- 17. Find average years of experience by department
SELECT department, AVG(years_at_company) AS average_experience
FROM employees
GROUP BY department;

-- 18. Find employees who work overtime
SELECT employee_name, department, job_role
FROM employees
WHERE overtime = 'Yes';

-- 19. Categorize employees by experience
SELECT employee_name, years_at_company,
CASE
    WHEN years_at_company < 2 THEN 'New'
    WHEN years_at_company BETWEEN 2 AND 4 THEN 'Mid-level'
    ELSE 'Experienced'
END AS experience_level
FROM employees;

-- 20. Count employees by overtime status
SELECT overtime, COUNT(*) AS total_employees
FROM employees
GROUP BY overtime;

-- 21. Average salary by experience level
SELECT
CASE
    WHEN years_at_company < 2 THEN 'New'
    WHEN years_at_company BETWEEN 2 AND 4 THEN 'Mid-level'
    ELSE 'Experienced'
END AS experience_level,
AVG(monthly_salary) AS average_salary
FROM employees
GROUP BY experience_level;

-- 22. Employees earning above their department's average salary
SELECT e.employee_name, e.department, e.monthly_salary
FROM employees e
WHERE e.monthly_salary >
(
    SELECT AVG(monthly_salary)
    FROM employees
    WHERE department = e.department
);

-- 23. Rank employees by salary
SELECT employee_name, department, monthly_salary,
DENSE_RANK() OVER (ORDER BY monthly_salary DESC) AS salary_rank
FROM employees;

-- 24. Calculate department-wise attrition percentage
SELECT department,
COUNT(*) AS total_employees,
SUM(attrition = 'Yes') AS employees_left,
ROUND(SUM(attrition = 'Yes') / COUNT(*) * 100, 2) AS attrition_percentage
FROM employees
GROUP BY department;

-- 25. Final HR Analytics Summary
SELECT
COUNT(*) AS total_employees,
SUM(attrition = 'Yes') AS employees_left,
ROUND(SUM(attrition = 'Yes') / COUNT(*) * 100, 2) AS attrition_rate,
ROUND(AVG(monthly_salary), 2) AS average_salary,
ROUND(AVG(age), 2) AS average_age,
SUM(overtime = 'Yes') AS overtime_employees
FROM employees;
