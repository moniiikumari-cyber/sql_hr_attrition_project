CREATE DATABASE hr_analytics;
USE hr_analytics;

-- Employees Table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    job_role VARCHAR(50),
    salary INT,
    join_date DATE,
    attrition VARCHAR(3)   -- Yes / No
);

INSERT INTO employees VALUES
(1,'Rohit Kumar', 29, 'Male', 'Sales', 'Sales Executive', 45000, '2020-01-09', 'No'),
(2,'Anjali Verma', 32, 'Female', 'HR', 'HR Manager', 60000, '2019-05-10', 'No'),
(3,'Aman Sharma', 26, 'Male', 'IT', 'Software Engineer', 55000, '2021-11-15', 'Yes'),
(4,'Riya Singh', 34, 'Female', 'IT', 'Senior Developer', 78000, '2018-07-18', 'No'),
(5,'Priya Das', 30, 'Female', 'Finance', 'Accountant', 40000, '2020-08-20', 'Yes'),
(6,'Vikas Yadav', 28, 'Male', 'Sales', 'Sales Executive', 48000, '2022-01-10', 'No'),
(7,'Rohan Mehta', 35, 'Male', 'Finance', 'Senior Accountant', 65000, '2017-12-05', 'No');