SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 2;

SELECT first_name, SUBSTRING(first_name,3,2), birth_date, SUBSTRING(birth_date,6,2) AS Birth_Month
FROM employee_demographics;

SELECT first_name, last_name, CONCAT(first_name,' ', last_name) AS Full_name
FROM employee_demographics;

SELECT first_name, last_name, age,
CASE
	WHEN age <= 30 THEN 'Young'
    WHEN age BETWEEN 30 and 50 THEN 'Old'
    WHEN age > 50 THEN 'Very Old'
END AS Age_classification
FROM employee_demographics;
