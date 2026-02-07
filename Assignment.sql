select database();
create database CompanyDB;
use CompanyDB;

-- Table Departments
create table Department(
DeptID int primary key auto_increment,
DeptName varchar(50) not null unique,
Location varchar(100) not null
);
select * from department;
-- Table Employees
create table Employees(
EmpID int primary key auto_increment,
First_name varchar(50) not null,
Last_name varchar(50) not null,
DOB date,
Email varchar(100) unique not null,
Ismanager boolean,
Salary decimal(10,2) not null check(Salary>0),
DeptID int,
foreign key(DeptID) references Department(DeptID)
);

-- Table Project
create table Projects(
ProjectID int primary key auto_increment,
Project_name varchar(100) not null,
StartDate date not null,
EndDate date,
Budget decimal(15,2) check(Budget>1000),
DeptID int,
foreign key(DeptID) references Department(DeptID)
);
show databases;
show tables;
desc department;

insert into department 
(deptid,deptname,location) values
(1, 'HR', 'Delhi'),
(2, 'Finance', 'Mumbai'),
(3, 'IT', 'Bengaluru'),
(4, 'Marketing', 'Pune'),
(5, 'Sales', 'Hyderabad'),
(6, 'Operations', 'Chennai'),
(7, 'Logistics', 'Kolkata'),
(8, 'Admin', 'Delhi'),
(9, 'Legal', 'Mumbai'),
(10, 'Customer Support', 'Noida'),
(11, 'Research', 'Bengaluru'),
(12, 'Procurement', 'Pune'),
(13, 'Quality Assurance', 'Hyderabad'),
(14, 'Training', 'Chennai'),
(15, 'Security', 'Kolkata'),
(16, 'Public Relations', 'Delhi'),
(17, 'Design', 'Bengaluru'),
(18, 'Product', 'Pune'),
(19, 'Data Science', 'Hyderabad'),
(20, 'Innovation', 'Chennai');

desc employees;
alter table employees add column Phone_no int;
alter table employees modify column phone_no bigint;
select * from employees;
insert into employees
(first_name,last_name,dob,email,ismanager,salary,deptid,phone_no) values
('Ravi', 'Kumar', '1985-04-12', 'ravi.kumar@company.com', TRUE, 85000, 3, 9876543210),
('Priya', 'Sharma', '1990-08-22', 'priya.sharma@company.com', FALSE, 45000, 3, 9123456789),
('Amit', 'Verma', '1987-11-05', 'amit.verma@company.com', TRUE, 78000, 2, 9345678901),
('Neha', 'Gupta', '1993-06-15', 'neha.gupta@company.com', FALSE, 42000, 2, 9456789012),
('Manish', 'Singh', '1989-02-10', 'manish.singh@company.com', TRUE, 72000, 1, 9567890123),
('Pooja', 'Mehta', '1994-09-25', 'pooja.mehta@company.com', FALSE, 38000, 1, 9678901234),
('Suresh', 'Reddy', '1986-03-08', 'suresh.reddy@company.com', TRUE, 90000, 5, 9789012345),
('Lakshmi', 'Iyer', '1992-12-12', 'lakshmi.iyer@company.com', FALSE, 40000, 5, 9890123456),
('Rajesh', 'Patil', '1988-07-20', 'rajesh.patil@company.com', TRUE, 65000, 4, 9012345678),
('Anita', 'Joshi', '1995-05-18', 'anita.joshi@company.com', FALSE, 36000, 4, 9123456790),
('Deepak', 'Yadav', '1991-01-30', 'deepak.yadav@company.com', TRUE, 80000, 6, 9234567891),
('Kiran', 'Das', '1996-11-14', 'kiran.das@company.com', FALSE, 39000, 6, 9345678912),
('Arun', 'Nair', '1984-10-05', 'arun.nair@company.com', TRUE, 95000, 11, 9456789123),
('Meera', 'Chopra', '1993-07-27', 'meera.chopra@company.com', FALSE, 43000, 11, 9567891234),
('Vikram', 'Menon', '1989-09-09', 'vikram.menon@company.com', TRUE, 70000, 7, 9678912345),
('Divya', 'Mishra', '1995-03-19', 'divya.mishra@company.com', FALSE, 41000, 20, 9234678901),
('Sneha', 'Rao', '1997-04-04', 'sneha.rao@company.com', FALSE, 35000, 7, 9789123456),
('Ashok', 'Bansal', '1985-02-17', 'ashok.bansal@company.com', TRUE, 87000, 19, 9891234567),
('Nisha', 'Kapoor', '1992-06-22', 'nisha.kapoor@company.com', FALSE, 46000, 19, 9012456789),
('Karthik', 'Shetty', '1990-12-01', 'karthik.shetty@company.com', TRUE, 92000, 20, 9123567890);
	
desc projects;
insert into projects 
(project_name,startdate,enddate,budget,deptid) values
('HR Management System', '2023-01-01', '2023-06-30', 250000, 1),
('Employee Onboarding App', '2023-07-01', '2023-12-31', 180000, 1),
('Payroll Automation', '2023-03-01', '2023-09-15', 300000, 2),
('Tax Filing System', '2023-10-01', '2024-03-31', 220000, 2),
('ERP Implementation', '2023-04-01', '2024-03-31', 1200000, 3),
('Cloud Migration', '2023-06-15', '2024-02-28', 900000, 3),
('Cybersecurity Upgrade', '2024-01-01', '2024-09-30', 750000, 3),
('Digital Marketing Campaign', '2023-02-15', '2023-08-20', 200000, 4),
('Brand Awareness Drive', '2023-09-01', '2024-01-31', 150000, 4),
('Salesforce CRM', '2023-05-01', '2023-12-31', 500000, 5),
('Retail Expansion Project', '2024-01-15', '2024-08-30', 420000, 5),
('Inventory Optimization', '2023-06-01', '2023-11-30', 450000, 6),
('Process Automation', '2024-02-01', '2024-07-31', 380000, 6),
('Logistics Tracking App', '2023-07-01', '2023-12-31', 350000, 7),
('Fleet Management System', '2024-03-01', '2024-10-31', 270000, 7),
('AI Research Project', '2023-11-01', '2024-10-31', 2000000, 11),
('Data Analytics Pilot', '2024-01-15', '2024-08-15', 950000, 11),
('Machine Learning Model', '2024-08-01', '2025-01-31', 1500000, 19),
('Deep Learning NLP Project', '2024-09-15', '2025-06-30', 1700000, 19),
('Innovation Hub Setup', '2024-09-01', '2025-03-31', 1800000, 20),
('Smart Solutions Incubator', '2025-01-01', '2025-12-31', 2100000, 20);
select * from projects;

-- Display all details of the projects table.
select * from projects;

-- Display ProjectID as "PID" and ProjectName as "PROJECT TITLE".
select projectid pid,project_name 'project title' from projects;

-- Display details of employees whose salary is greater than 90,000.
select * from employees
where salary>90000;

-- Display all employees with salary between 40,000 and 70,000.
select * from employees
where salary>=40000 and salary<=70000;

select * from employees
where salary between 40000 and 70000;

-- Display employees whose first name starts alphabetically between 'K' and 'S'

select * from employees
where first_name between 'k' and 's';

-- Display projects for departments 2, 5, and 7.
select * from projects;
select * from projects 
where deptid in (2,5,7);

-- Display employees who are not in departments 1 and 3.
select * from employees
where deptid not in (1,3);

select * from employees
where deptid <>1 and deptid<>3;

-- Display all department names in ascending order.
select * from department
order by deptname;
-- descending
select * from department
order by deptname desc;

select * from department
order by deptid desc;

-- Display employees ordered by Salary descending and deptid ascending.
select * from employees;
select * from employees 
order by salary desc,
deptid asc;

update employees set salary=50000
where empid in (4,6,8);
-- Update salary of employee with EmpID = 5 to 95,000.
update employees set salary=95000
where empid=5;

-- Increase salary to 60,000 for employees in DeptID = 2.
update employees set salary=60000
where deptid=2;

select * from employees
where deptid=2;

select * from projects;
-- Delete all projects of department 3
delete from projects
where deptid=3;

select * from employees;
select * from department;
select * from projects;
-- Assignment 4
-- 1.Display employee FirstName and LastName as Employee_Name along with Salary as Monthly_Income.
select concat(' ',first_name,last_name) Employee_Name,
salary as Monthly_income
from employees;
-- 2. Display all employees who belong to department 10.
select * from employees 
where deptid=11;

-- 3. List all projects details whose budget is between 2,00,000 and 5,00,000.
select * from projects
where budget between 200000 and 500000;

-- 4. Display employees working in departments (5, 8, 12, 15)
select * from employees 
where deptid in (5,7,12,15);

-- 5. Display employees who are not in departments (2, 4, 6)
select * from employees 
where deptid not in (2,4,6);

-- 6. Display all employees whose PhoneNumber is NULL
select * from employees
where phone_no=null;

-- 8. Display all employees ordered by Salary in descending order
select * from employees
order by salary desc;

-- 10. Increase the salary of employees in department 7 by 10%
update employees set salary=salary+salary*10/100
where deptid=7;

-- 11. Delete all employees who belong to department 20
delete from employees
where deptid=20;

-- 12. Insert a new employee into the Employees table with values
insert into employees
(empid,first_name,last_name,dob,email,ismanager,salary,deptid,phone_no)
values
(25,'Raj','Kumar',null,'rajkumar@company.com',0,72000,8,null);
desc employees;

-- 13. Display all employees who are managers (IsManager IS TRUE)
select * from employees
where ismanager=1;

-- 14. Display employee full name by concatenating FirstName and LastName as FullName
select concat(first_name,' ',last_name)'Full Name' from employees;
select concat_ws(' ',first_name,last_name)'Full Name' from employees;

-- 15. Display distinct DeptIDs from the employees table and show only the first 5 rows
select distinct deptid from department;

select * from employees;
update employees set salary=salary-10
where empid>0;

select * from department;

select distinct location from department;

select * from employees
order by salary desc
limit 5;

select * from employees
order by salary desc
limit 1 offset 1;

-- Day 7 aggregate function--
use companydb;
select * from employees;
-- Maximum salary
select max(salary) as Highest_salary 
from employees;
-- Minimum salary
select min(salary) as Lowest_salary
from employees;
-- Average salary
select round(avg(salary),2) as Average_salary 
from employees;
-- Total salary
select sum(salary) as Total_salary
from employees;

-- Number of employees
select count(*) as number_of_emp from employees;

select count(*) as number_of_emp,
max(salary) Maximun,
min(salary) Minimum,
avg(salary) Average,
sum(salary) Total
from employees;

select * from employees
where salary>(select avg(salary) from employees);

select sum(salary) from employees
where deptid in (1,3,5);

-- Group by
select deptid ,sum(budget) 
from projects
group by deptid
order by sum(budget) desc;

select deptid ,sum(budget) 
from projects
group by 1
order by sum(budget) desc;

-- no.of employee in each dept
select deptid, count(*)
from employees
group by deptid;

-- dept wise min and max budget project
select deptid,min(budget) MIN,
max(budget) MAX
from projects
group by deptid
order by max(budget) desc;

select deptid,sum(budget) Total
from projects
group by deptid
having Total>350000;

select * from employees;
select * from department;
select * from projects;
select deptname,count(*) from employees
group by deptid;

select deptid,count(Ismanager) Managers
from employees
group by deptid
having managers=True;

-- String Functions
use companydb;
show tables;
select * from employees;

select *, 
length(First_name) NameLength from employees;
select * from projects;
select *,
length(Project_Name) Proj_name_len
from projects;

select * from projects
where length(project_name)>20;

select *,
lower(project_name) lcase
from projects;

select *,
upper(project_name) ucase
from projects;

select trim("     hello      ") Result;
select ltrim("     hello      ") Result;
select rtrim("     hello      " )result;

select now() Currentdate;
select * from employees;
select substr("Anuj",1,3);
select * ,
concat_ws("_",substr(First_name,1,3),substr(last_name,1,3),deptid) UserName
from employees;

select lpad(cast(phone_no as char),14,'+91-') Updated
from employees;

select reverse("Hello World");

select if(strcmp("Hello","Hello")=0,"Correct","Wrong");

insert into employees
(First_Name,last_Name,DOB,Email,IsManager,Salary,Deptid,phone_no)
values
('Kavi', 'Kumar', '1985-04-12', 'kavi.kumar@company.com', TRUE, 85000, 6, 9876943210),
('Priyanka', 'Sharma', '1990-08-22', 'priyanka.sharma@company.com', FALSE, 45000, 3, 9128456789),
('Amita', 'Verma', '1987-11-05', 'amita.verma@company.com', TRUE, 78000, 9, 9345688901),
('Nehal', 'Gupta', '1993-06-15', 'nehal.gupta@company.com', FALSE, 42000, 7, 9456589012);

select deptid,count(*) from employees
where IsManager = 1
group by 1;

select 
if(ismanager=1,'Manager','Employee') Post_name,
count(*) Head_Count
from employees
group by ismanager;

-- Practice Questions: assignment6
-- String Functions

-- 1. Display FirstName in uppercase for all employees.
use companydb;
select * from employees;
select *,
 ucase(First_name) as Name_in_Ucase
from employees;

-- 2. Display LastName in lowercase for all employees.
select *,
lcase(last_name) as Name_in_Lcase
from employees;
-- 3. Show the length of each employee’s FirstName.
select *,
length(First_name) as Name_length
from employees;
-- 4. Display the first 3 characters of each employee’s LastName.
select *,
substr(last_name,1,3) as first_3_char
from employees;
-- 5. Concatenate FirstName and LastName with a space in between and show it as FullName.
select *,
concat_ws(" ",First_name,last_name) as Full_name
from employees;
-- 6. Display employees whose FirstName ends with "n" using LIKE.
select *
from employees
where first_name like '%n';

-- 7. Find employees whose LastName starts with "S".
select * from employees
where last_name like "s%";

-- 8. Find employees whose FirstName contains "an".
select * from employees
where first_name like "%an%";

-- 9. Replace "a" with "@" in all FirstName values.
select *,
replace(first_name,"a","@")
from employees;
-- 10. Trim spaces from FirstName and display.
select *,
trim(first_name) as updated
from employees;

select First_name ,salary,
if (salary>=80000,'yes','no') High_salary
from employees;
select * from employees;
select *,
if (ismanager=1,'Manager','Employee') Manager_status
from employees;

select *,
case
when salary>80000 then "High"
when salary between 50000 and 80000 then "Mid"
else "Low"
end "category"
from employees;

/* 4. Display DeptID, and use CASE to label it as:
- "Tech" if deptid in (5, 8, 12)
- "HR" if deptid in (2, 6)
- "Others" for all other deptids */
select *,
case
when deptid in (5,8,12) then "Tech"
when deptid in (2,6) then "HR"
else "Others"
end "Department"
from employees;

-- 5. Declare a variable @bonus = 5000, and display each employee’s FirstName, Salary, and Salary + @bonus as New_Salary.
select 5000 into @bonus;

select first_name,salary,salary+@bonus as Bonus
from employees;
-- 6. Declare a variable @dept = 8 and display all employees from department 8 using it.
select 8 into @depat;
select first_name,last_name,
from employees
where deptid=depat;
select * from employees;