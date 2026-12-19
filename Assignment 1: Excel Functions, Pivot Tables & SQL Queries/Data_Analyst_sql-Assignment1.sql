Use interviewdb

CREATE TABLE employees (
 emp_id INT PRIMARY KEY,
 name VARCHAR(50),
 department VARCHAR(30),
 salary INT,
 hire_date DATE
);
INSERT INTO employees VALUES
(1, 'Aarav', 'Electronics', 55000, '2022-01-10'),
(2, 'Bhavya', 'Fashion', 48000, '2021-05-15'),
(3, 'Chirag', 'Electronics', 52000, '2023-03-20'),
(4, 'Diya', 'Fashion', 72000, '2020-07-01'),
(5, 'Eshan', 'Electronics', 60000, '2022-11-12'),
(6, 'Farah', 'Grocery', 45000, '2023-08-05'),
(7, 'Gaurav', 'Fashion', 85000, '2019-04-22'),
(8, 'Hina', 'Grocery', 42000, '2024-01-18'),
(9, 'Ishan', 'Grocery', 55000, '2022-09-10'),
(10,'Jiya', 'Electronics', 78000, '2020-12-01');
CREATE TABLE sales (
 sale_id INT PRIMARY KEY,
 emp_id INT,
 product VARCHAR(50),
 amount INT,
 sale_date DATE
);
INSERT INTO sales VALUES
(101, 1, 'Laptop', 110000, '2025-02-03'),
(102, 2, 'Saree', 22500, '2025-02-05'),
(103, 3, 'Headphones', 15000, '2025-02-06'),
(104, 4, 'Shoes', 6600, '2025-02-07'),
(105, 5, 'Smartphone', 128000, '2025-02-09'),
(106, 1, 'Tablet', 18000, '2025-02-11'),
(107, 6, 'Rice', 1600, '2025-02-12'),
(108, 7, 'Watch', 7000, '2025-02-14'),
(109, 8, 'Oil', 2700, '2025-02-15'),
(110, 3, 'Mouse', 7192, '2025-02-18');


------------------------

# Display all rows of the employees table (basic SELECT).
select * from employees;

#2 List employees from the 'Fashion' department only (WHERE clause).
select * from employees where department="Fashion";

#3 Display all employees sorted by salary in descending order (ORDER BY).

select * from employees order by salary desc;

#4 Display the names of employees whose salary is between 50000 and 70000 (BETWEEN).

select * from employees where salary between 50000 and 70000;

#5 Find the total number of employees in each department (GROUP BY + COUNT).

select count(emp_id) no_of_employees,department from employees group by department;


#6 Find the average salary per department (GROUP BY + AVG).

select avg(salary),department from employees group by department;

#7 Find departments where the average salary is greater than 50000 (GROUP BY + HAVING).

select avg(salary)avg_salary ,department from employees group by department having avg_salary>50000;

#8 JOIN: Show emp_id, name, product, and amount for all sales (INNER JOIN sales and employees).
select e.emp_id,e.name,s.product,s.amount
from employees e
inner join sales s
on e.emp_id=s.emp_id
order by emp_id;

#9 Find the total sales amount made by each employee (JOIN + GROUP BY + SUM).

select e.name,sum(s.amount)total_sales from employees e
join sales s
on e.emp_id=s.emp_id
group by e.name;

#10 Subquery: Find employees whose salary is greater than the average salary of all employees.

select avg(salary) from employees; #59200.0000
select name ,salary from employees where salary > (select avg(salary) from employees);


/*
3.2 CRUD Operations (Create, Update, Delete)
Write and execute the following statements. Verify with a SELECT after each:
# Operation
1 INSERT: Add a new employee (emp_id=11, name='Kavya', department='Fashion', salary=50000, hire_date='2025-03-01').
2 UPDATE: Increase the salary of all 'Grocery' department employees by 10%.
3 DELETE: Remove the employee with emp_id=11 (the one inserted in step 1)*/

insert into employees values(11,'Kavya','Fashion',50000,'2025-03-01');

select * from employees;

update employees set salary=salary+(salary*10/100) where department="Grocery";
select * from employees where department="Grocery";

delete from employees where emp_id=11;

 
