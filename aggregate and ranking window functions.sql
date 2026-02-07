-- Aggregate window functions practice
use sales_db;
-- Show each order’s amount + the average order amount for that customer.
select * from customers;
select * from orders;
select * from orderdetails;

select *,
avg(total_amount) over(partition by customer_id  ) avg_price
from orders;

select *,
sum(total_amount) over(partition by customer_id)
from orders;

select o.*,
c.name
from customers c 
join 
orders o
using (customer_id);

select count(total_amount) from orders;

use companydb;
show tables;
select * from projects;

select *,
min(budget) over(partition by deptid) min_budget,
max(budget) over(partition by deptid) max_budget,
sum(budget) over(partition by deptid) total_budget,
avg(budget) over(partition by deptid) avg_budget,
count(budget) over(partition by deptid) no_of_projects
from projects;

select row_number() over(),
projects.*from projects;

select 
row_number() over(partition by deptid),
projects.* from projects;

-- rank
select 
rank() over(partition by deptid order by budget desc),
projects.* from projects;

select 
dense_rank() over(partition by deptid order by budget desc),
projects.* from projects;

select 
row_number() over(partition by deptid order by budget desc) 'row_no',
rank() over(partition by deptid order by budget desc) 'Ranking',
dense_rank() over(partition by deptid order by budget desc) 'Fair_Ranking',
projects.* from projects;