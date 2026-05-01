create database company_db;
use company_db;
-- Q1 create a New Database and  Table for Employees ?

create table employees(
employee_id int primary key,
first_name varchar(50),
last_name varchar(50),
department varchar(50),
salary int,
hire_date date);
select * from employees;

-- Q2  Insert Data into Employees Table?

INSERT INTO employees ()
VALUES
(101, 'Amit', 'Sharma', 'HR', 50000, '2020-01-15'),
(102, 'Riya', 'Kapoor', 'Sales', 75000, '2019-03-22'),
(103, 'Raj', 'Mehta', 'IT', 90000, '2018-07-11'),
(104, 'Neha', 'Singh', 'IT', 85000, '2021-09-01'),
(105, 'Arjun', 'Verma', 'Finance', 60000, '2022-02-10');

 -- Q3 Display All Employee Records Sorted by Salary (Lowest to Highest)?
 
SELECT * 
FROM employees
ORDER BY salary ASC;

-- Q4 Show Employees Sorted by Department (A–Z) and Salary (High → Low) ?

SELECT * 
FROM employees
ORDER BY department ASC, salary DESC;

-- Q5 List All Employees in the IT Department, Ordered by Hire Date (Newest First)  ?

SELECT * 
FROM employees
WHERE department = 'IT'
ORDER BY hire_date DESC;

-- Q6 Create and Populate a Sales Table ?

create table sales(
sales_id int primary key,
customer_name varchar(50),
Amount varchar(50),
sales_date date);

select * from sales;

Insert into sales()
values 
(1, 'Aditi', '1500' , '2024-08-01'),
(2, 'Rohan', '2200' , '2024-08-03'),
(3, 'Aditi', '3500' , '2024-09-05'),
(4, 'meena', '2700' , '2024-09-15'),
(5, ' Rohan', '4500' , '2024-09-25');

-- Q7 . Display All Sales Records Sorted by Amount (Highest → Lowest) ?

SELECT * 
FROM sales
ORDER BY amount  DESC;

-- Q8 Show All Sales Made by Customer “Aditi” ?

select * from 
sales
where customer_name = 'aditi'
ORDER BY amount  DESC;

-- Q9 . What is the Difference Between a Primary Key and a Foreign Key ?
- ANS A Primary Key uniquely identifies each record in a table.
- example :- - employee_id INT PRIMARY KEY
A Foreign Key creates a link between two tables.
example :-
employee_id INT,
FOREIGN KEY (employee_id) REFERENCES employees(employee_id)

Q10 . What Are Constraints in SQL and Why Are They Used?
Answer :-  Constraints are rules enforced on data in a table to maintain accuracy, reliability, and integrity.
 Constraints Are Used :-
Data Integrity → Prevents duplicate or invalid entries.
Consistency → Ensures rules are applied across all records.
Reliability → Makes queries and reports trustworthy.
Relationships → Maintains proper links between tables