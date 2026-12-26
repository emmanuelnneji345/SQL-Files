-- <50000 = 5%
-- > 50000 = 7%
-- if Dept is Finance = 10% Bonus

SELECT first_name, last_name, salary,
CASE
	WHEN salary <50000 THEN salary + (salary * 0.05)
    WHEN salary >50000 THEN salary + (salary * 0.07)
END AS Salary_increment,
CASE
	WHEN dept_id = 6 THEN salary + (salary * 0.1)
END AS Bonus
FROM employee_salary