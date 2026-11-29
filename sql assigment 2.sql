drop schema employeedb;
create database if not exists employeedb;
use employeedb;
create table if not exists department(
department_id int primary key,
department_name varchar(100)
);
create table IF NOT exists LOCATION(
location_id int primary key,
location_name varchar(120)
);
create table if not exists employees(
emp_id int primary key,
employee_name varchar(100),
gender enum("m","f"),
age int,
hire_date date,
designation varchar(100),
department_id int,
location_id int ,
foreign key (department_id)references department(department_id),
foreign key (location_id) references location(location_id)
);
alter table employees add column salary decimal(10,2);
insert into department
values(01,'hr'),(02,'IT'),(03,'sales'),(04,'market');
insert into location
values(01,'hosur'),(02,'chennai'),(03,'salem'),(04,'trichy');INSERT INTO employees (emp_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary)
VALUES
(001, 'jonn', 'm', 38, '2017-06-22', 'hosur', 01, 1, 50000),
(002, 'sakthi jaa', 'f', 22, '2026-06-30', 'chennai', 02, 2, 1000000),
(003, 'arun', 'm', 28, '2018-03-18', 'salem', 03, 3, 40000),
(004, 'latha', 'f', 35, '2019-05-17', 'trichy', 04, 4, 2000000);
INSERT INTO employees (emp_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary)
VALUES(006,'sheru','m',40,'2013-04-14','hosur',02,1,58000);
INSERT INTO employees (emp_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary)
VALUES(009,'sam','m',40,'2018-04-14','hosur',02,1,78000);
INSERT INTO employees (emp_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary)
VALUES(008,'mari','m',40,'2013-04-14',null,02,1,60000);
insert into department values(05,'Data Scientist');
INSERT INTO employees (emp_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary)
VALUES(010,'sam','m',20,'2018-06-14','hosur',02,1,78000),(011,'kirshna','m',20,'2018-06-23','hosur',02,1,65000);
select * from employees;


select distinct salary from employees;
select age as employee_age ,salary as employee_salary from employees;
select employee_name ,hire_date,salary from employees
where salary > 50000 and hire_date < '2016-01-01';

update employees
set designation= " madurai"
where  designation is null or designation= " madurai";
select employee_name,department_id,salary from employees
order by department_id asc , salary desc;

select emp_id,employee_name,hire_date from employees
where hire_date >= '2018-01-01' and hire_date <='2018-12-31'
order by hire_date desc
limit 5;
select emp_id,employee_name,hire_date from employees
where year(hire_date)
limit 5;

select sum(salary) total_salary from employees;
select min(age) from employees;
select location.location_name,max(employees.salary) from employees
join location on employees.location_id = location.location_id
group by location.location_name;

select department.department_name,
max(employees.salary) ,employees.designation 
from employees
join department on employees.department_id = department.department_id
group by  department.department_name,employees.designation;

select d.department_name,count(e.emp_id), e.employee_name 
from employees e
left join department d on e.department_id = d.department_id
group by  d.department_name,e.emp_id, e.employee_name 
having count(emp_id)< 5
;
select l.location_name,avg(e.age),e.gender,e.employee_name 
from employees e
left join  location l on l.location_id=e.location_id
where gender ='f' 
group by l.location_name,e.age,e.gender,e.employee_name
having avg(e.age) between 30 and 40
; 

select d.department_name,e.designation, e.employee_name
from employees e
inner join department d on e.department_id = d.department_id
group by  d.department_name,e.designation, e.employee_name;

select d.department_name,e.emp_id as total_emp
from employees e
left join department d on e.department_id = d.department_id
group by  d.department_name,e.emp_id;

select l.location_name,e.employee_name 
from employees e
right join  location l on l.location_id=e.location_id
group by l.location_name,e.employee_name ;

select d.department_name,l.location_name from department d
cross join location l ;

select e1.emp_id, e1.employee_name, e1.department_id,e2.emp_id, e2.employee_name, e2.department_id
from employees e1
join employees e2 on e1.department_id=e2.department_id and e1.emp_id < e2.emp_id
order by e1.department_id,e1.emp_id,e2.emp_id;

SELECT
    emp_id,
    employee_name,
    department_id,
    salary,
    RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees
ORDER BY salary_rank, emp_id;

SELECT
    emp_id,
    employee_name,
    department_id,
    salary,
    dense_rank() OVER (partition BY department_id order by salary DESC) AS salary_rank
FROM employees
ORDER BY salary_rank, emp_id;

SELECT
    emp_id,
    employee_name,
    department_id,
    salary,
   sum(salary) OVER (partition BY department_id order by salary DESC) AS  runing_salary_rank
FROM employees
ORDER BY department_id,runing_salary_rank desc, emp_id;



