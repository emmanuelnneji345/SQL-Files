SELECT *
FROM employee_demographics as dem;



WITH employee_merge AS(
SELECT dem.first_name, dem.last_name, sal.salary, dem.gender, AVG(sal.salary) OVER(PARTITION BY dem.gender) AS average_salary
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
INNER JOIN parks_departments AS pd
	ON sal.dept_id = pd.department_id
)
    
SELECT *
FROM employee_merge;
