-- Top 5 highest-paid employees
use company_db;
SELECT employee_id, first_name, last_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 5;

-- Find the 2nd highest salary. 
SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;
-- Find the highest-paid employee from each department.
SELECT d.department_name,
       e.first_name,
       e.last_name,
       e.salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id);
-- Find the top 2 employees from each department.
SELECT *
FROM (
    SELECT e.*,
           ROW_NUMBER() OVER (
               PARTITION BY department_id
               ORDER BY salary DESC
           ) AS salary_rank
    FROM employees e
) AS ranked
WHERE salary_rank <= 2;
-- Find the department with the highest average salary.
SELECT d.department_name,
       AVG(e.salary) AS average_salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY average_salary DESC
LIMIT 1;

-- Department with the highest total salary expense
SELECT d.department_name,
       SUM(e.salary) AS total_salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY total_salary DESC
LIMIT 1;
-- Number of employees in each department
SELECT d.department_name,
       COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;
-- City having the highest number of employees
 SELECT city,
       COUNT(*) AS employee_count
FROM employees
GROUP BY city
ORDER BY employee_count DESC
LIMIT 1;

-- Employees earning more than company average salary
 SELECT employee_id,
       first_name,
       last_name,
       salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);
-- Employees earning more than their department average
SELECT e.employee_id,
       e.first_name,
       e.last_name,
       e.department_id,
       e.salary
FROM employees e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);
-- Employees who joined after 2023-01-01
SELECT employee_id,
       first_name,
       last_name,
       joining_date
FROM employees
WHERE joining_date > '2023-01-01';
-- Average salary of employees in each city
 SELECT city,
       AVG(salary) AS average_salary
FROM employees
GROUP BY city;
-- Highest salary in each city
SELECT city,
       MAX(salary) AS highest_salary
FROM employees
GROUP BY city;