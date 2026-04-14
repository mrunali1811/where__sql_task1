CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    age INT CHECK (age > 18),
    department VARCHAR(50),
    salary NUMERIC(10,2),
    join_date DATE
);

select * from employees

INSERT INTO employees (emp_id, name, gender, age, department, salary, join_date) VALUES
(1, 'Amit Sharma', 'Male', 25, 'IT', 45000.00, '2022-01-15'),
(2, 'Priya Singh', 'Female', 28, 'HR', 40000.00, '2021-03-10'),
(3, 'Rahul Verma', 'Male', 30, 'Finance', 55000.00, '2020-07-22'),
(4, 'Sneha Patil', 'Female', 26, 'IT', NULL, '2023-02-18'),
(5, 'Karan Mehta', 'Male', 32, 'Marketing', 60000.00, NULL),
(6, 'Neha Joshi', 'Female', NULL, 'HR', 42000.00, '2022-06-25'),
(7, 'Rohit Gupta', 'Male', 29, NULL, 52000.00, '2021-09-30'),
(8, 'Pooja Desai', 'Female', 31, 'Finance', NULL, '2020-12-12'),
(9, 'Vikas Yadav', 'Male', 35, 'Operations', 62000.00, '2018-08-19'),
(10, 'Anjali Kulkarni', 'Female', 24, 'Marketing', 39000.00, NULL),
(11, 'Suresh Nair', 'Male', NULL, 'Operations', 61000.00, '2019-05-14'),
(12, 'Meena Iyer', 'Female', 29, 'IT', 53000.00, '2021-10-20');


SELECT * FROM employees WHERE department = 'IT';

SELECT * FROM employees WHERE salary = 45000;

SELECT * FROM employees WHERE department != 'HR';

SELECT * FROM employees WHERE salary > 50000;

SELECT * FROM employees WHERE age < 30;

SELECT * FROM employees WHERE age <= 30;

SELECT * FROM employees 
WHERE department = 'IT' AND salary > 50000;

SELECT * FROM employees 
WHERE department = 'IT' OR department = 'HR';

SELECT * FROM employees 
WHERE NOT department = 'IT';

SELECT * FROM employees 
WHERE salary BETWEEN 40000 AND 60000;

SELECT * FROM employees 
WHERE department IN ('IT', 'HR', 'Finance');

SELECT * FROM employees WHERE salary IS NULL;

SELECT * FROM employees WHERE age IS NOT NULL;

SELECT * FROM employees 
WHERE department = 'IT'
ORDER BY salary DESC;

SELECT * FROM employees
WHERE department = 'IT'
AND salary > 40000
AND age BETWEEN 25 AND 35;

