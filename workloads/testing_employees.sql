-- Employees: bounded salary results, current assignments, and group retention.
SELECT s.emp_no, s.from_date, s.to_date, s.salary, e.first_name, e.last_name
FROM salaries s
JOIN employees e ON s.emp_no = e.emp_no
WHERE s.emp_no BETWEEN 10001 AND 11000 AND s.to_date = '9999-01-01';

SELECT de.emp_no, de.dept_no, d.dept_name, e.first_name, e.last_name
FROM dept_emp de
JOIN employees e ON de.emp_no = e.emp_no
JOIN departments d ON de.dept_no = d.dept_no
WHERE de.emp_no BETWEEN 10001 AND 11000 AND de.to_date = '9999-01-01';

SELECT d.dept_no, d.dept_name, COUNT(*) AS current_assignments
FROM dept_emp de
JOIN departments d ON de.dept_no = d.dept_no
WHERE de.to_date = '9999-01-01'
GROUP BY d.dept_no, d.dept_name;

-- Q4: Current titles for a bounded employee range.
SELECT t.emp_no, e.first_name, e.last_name, t.title
FROM titles t
JOIN employees e ON t.emp_no = e.emp_no
WHERE t.emp_no BETWEEN 10001 AND 11000 AND t.to_date = '9999-01-01';

-- Q5: Salary range per employee in the same bounded range.
SELECT s.emp_no, MIN(s.salary) AS min_salary, MAX(s.salary) AS max_salary
FROM salaries s
WHERE s.emp_no BETWEEN 10001 AND 11000
GROUP BY s.emp_no;

-- Q6: Current department managers.
SELECT d.dept_no, d.dept_name, e.emp_no, e.first_name, e.last_name
FROM dept_manager dm
JOIN departments d ON dm.dept_no = d.dept_no
JOIN employees e ON dm.emp_no = e.emp_no
WHERE dm.to_date = '9999-01-01';

-- Q7: Hire counts by gender for a bounded employee range.
SELECT e.gender, COUNT(*) AS employees_hired
FROM employees e
WHERE e.emp_no BETWEEN 10001 AND 11000 AND e.hire_date >= '1990-01-01'
GROUP BY e.gender;

-- Q8: Current title counts for the same bounded employee range.
SELECT t.title, COUNT(*) AS employees_with_title
FROM titles t
WHERE t.emp_no BETWEEN 10001 AND 11000 AND t.to_date = '9999-01-01'
GROUP BY t.title;

-- Q9: Current department and salary for a bounded employee range.
SELECT e.emp_no, e.first_name, e.last_name, d.dept_name, s.salary
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no
JOIN salaries s ON e.emp_no = s.emp_no
WHERE e.emp_no BETWEEN 10001 AND 11000
  AND de.to_date = '9999-01-01'
  AND s.to_date = '9999-01-01';

-- Q10: Average current salary by department for a bounded employee range.
SELECT d.dept_name, AVG(s.salary) AS avg_current_salary
FROM salaries s
JOIN dept_emp de ON s.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no
WHERE s.emp_no BETWEEN 10001 AND 11000
  AND s.to_date = '9999-01-01'
  AND de.to_date = '9999-01-01'
GROUP BY d.dept_name;
