-- Joins

SELECT *
FROM Parks_and_Recreation.employee_demographics;

SELECT *
FROM Parks_and_Recreation.employee_salary;

-- Inner Join
SELECT *
FROM Parks_and_Recreation.employee_demographics AS dem -- Aliasing
INNER JOIN Parks_and_Recreation.employee_salary AS sal
    ON dem.employee_id = sal.employee_id
;

-- Outer Join
SELECT *
FROM Parks_and_Recreation.employee_demographics AS dem
RIGHT JOIN Parks_and_Recreation.employee_salary AS sal
    ON dem.employee_id = sal.employee_id
;

-- Self Join
SELECT emp1.employee_id AS emp_santa,
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp_name,
emp2.first_name AS first_name_emp,
emp2.last_name AS last_name_emp
FROM Parks_and_Recreation.employee_salary emp1
JOIN Parks_and_Recreation.employee_salary emp2
    ON emp1.employee_id + 1 = emp2.employee_id
;

-- Joining Multiple tables together
SELECT *
FROM Parks_and_Recreation.employee_demographics AS dem
INNER JOIN Parks_and_Recreation.employee_salary AS sal
    ON dem.employee_id = sal.employee_id
INNER JOIN Parks_and_Recreation.parks_departments pd
    ON sal.dept_id = pd.department_id
;

SELECT *
FROM Parks_and_Recreation.parks_departments;