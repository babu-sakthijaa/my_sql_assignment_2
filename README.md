# Employee Data Analysis using MySQL

## 📌 Project Overview

This project focuses on analyzing employee data using **MySQL**. It covers different SQL concepts such as DISTINCT, ALIAS, WHERE, ORDER BY, LIMIT, aggregate functions, GROUP BY, HAVING, JOINS, and WINDOW FUNCTIONS.

The main objective is to retrieve meaningful information from employee records, analyze salary details, understand department-wise and location-wise employee data, and perform advanced data analysis using SQL queries.

As an aspiring Data Analyst, I completed this project to improve my SQL querying and analytical skills through practical assignments.

## 🎯 Project Objectives

- Retrieve unique salary values from employee records.
- Filter employee information using SQL conditions.
- Sort and group employee records.
- Calculate salary and age statistics.
- Analyze department-wise and location-wise employee data.
- Combine multiple tables using SQL joins.
- Rank employees based on salary.
- Calculate running total salary by department.

## 🛠️ Tools & Technologies

- **MySQL** – Database Management System
- **SQL** – Structured Query Language
- **MySQL Workbench** – SQL Query Editor

## 📂 Database Structure

This project uses three tables:

### 1. Department Table

| Column | Description |
|---|---|
| department_id | Unique department ID |
| department_name | Department name |

### 2. Location Table

| Column | Description |
|---|---|
| location_id | Unique location ID |
| location_name | Location name |

### 3. Employees Table

| Column | Description |
|---|---|
| emp_id | Unique employee ID |
| employee_name | Employee name |
| gender | Employee gender |
| age | Employee age |
| hire_date | Employee joining date |
| designation | Employee job designation |
| department_id | Department reference |
| location_id | Location reference |
| salary | Employee salary |

## 1. Clauses & Operators

### DISTINCT
- Retrieve unique salary values from the Employees table.

### ALIAS (AS)
- Rename the age column as Employee_Age.
- Rename the salary column as Employee_Salary.

### WHERE Clause & Operators
- Retrieve employees earning more than ₹50,000 and hired before 01-01-2016.
- Find employees whose designation is missing and update it to Data Scientist.

## 2. Sorting & Grouping Data

### ORDER BY
- Sort employees by department ID in ascending order and salary in descending order.

### LIMIT
- Display the first five employees hired in 2018.

### Aggregate Functions
- Calculate the total salary of employees in the Finance department.
- Find the minimum age among all employees.

### GROUP BY
- Find the maximum salary for each location.
- Calculate the average salary for each designation containing the word Analyst.

### HAVING
- Find departments with fewer than three employees.
- Find locations where female employees have an average age below 30.

## 3. SQL JOINS

Joins are used to retrieve related information from multiple tables.

| Join Type | Analysis |
|---|---|
| INNER JOIN | Display employee names, designations, and department names. |
| LEFT JOIN | Display all departments and their employee counts, including departments without employees. |
| RIGHT JOIN | Display all locations and their assigned employees, including locations without employees. |
| CROSS JOIN | Display all possible combinations of departments and locations. |
| SELF JOIN | Find pairs of employees working in the same department, excluding self-pairs. |

## 4. Window Functions

Window functions help perform calculations across related rows without combining them into a single result.

### RANK()
- Rank employees based on salary.

### DENSE_RANK()
- Rank employees based on salary within each department.

### Running Total
- Calculate the running total of employee salaries department-wise.

## 📊 Key Analysis Areas

- Identify unique employee salary values.
- Analyze employees earning above ₹50,000.
- Find the minimum employee age.
- Compare salary distribution across locations.
- Analyze department-wise employee counts.
- Identify female employee age patterns by location.
- Compare employee salaries using ranking functions.
- Calculate department-wise running salary totals.

## 📚 SQL Concepts Learned

- DISTINCT and ALIAS
- WHERE Clause and Operators
- ORDER BY and LIMIT
- Aggregate Functions (SUM, MIN, AVG, MAX, COUNT)
- GROUP BY and HAVING
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- CROSS JOIN
- SELF JOIN
- RANK()
- DENSE_RANK()
- Window Functions
- Running Total

## 📁 Project Structure

```text
mysql-employee-data-analysis/
│
├── sql/
│   └── employee_analysis.sql
│
├── screenshots/
│   └── query_outputs.png
│
└── README.md
```

## 🏁 Conclusion

This project helped me gain practical experience in SQL data retrieval, filtering, sorting, grouping, and joining multiple tables. I also learned how to use window functions to rank employees and calculate running totals.

Through this assignment, I improved my ability to analyze employee information and extract meaningful insights from relational databases.

This project is part of my learning journey as an **Aspiring Data Analyst**.

## 👨‍💻 About Me

I am an aspiring Data Analyst interested in analyzing data and discovering useful insights. I am continuously developing my technical skills in SQL, Excel, Power BI, and Python through practical projects.

**Thank you for visiting my GitHub repository!**
