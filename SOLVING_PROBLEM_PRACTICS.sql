use salesdb;
use interview_prep;
use employee_schema;
use employee_fp10;
/* ----------------------------------------------JOIN CLAUSE-------------------------------------------------- */

-- show orderid and customername
select * from orders;
select * from customers;

select o.orderid,
       c.firstname,
       c.lastname
from orders as o
left join customers as c
on o.customerid=c.customerid;

-- Show order id, product name, product category
select * from orders;
select * from products;

select 
      o.orderid,
      p.product as productname,
      p.category
from orders as o
left join products as p
on o.productid=p.productid;

-- Show order id and salesperson name
select * from orders;
select * from employees;
select 
      o.orderid,
      e.firstname,
      e.lastname
from orders as o
left join employees as e
on e.employeeid=o.salespersonid;

-- Retrieve all employees along with their assigned project names
select
      e.employee_id,
      ep.project_name
from employee e
left join
employee_project ep
on e.employee_id=ep.employee_id;

-- List employees who are not assigned to any project.
select
      * 
from employee e
left join
employee_project ep
on e.employee_id=ep.employee_id
where ep.project_name is null;

-- Find all projects and the employees working on them.
select
      ep.project_name,
      e.employee_id
from employee_project ep 
left join
employee e
on ep.employee_id=e.employee_id;      

-- Show employee details along with project details using INNER JOIN.
select
      *
from employee e1
inner join 
employee_project e2
on e1.employee_id=e2.employee_id;

-- List employees and projects using LEFT JOIN to include those without projects.
select 
      e1.first_name as firstname,
      e1.last_name as lastname,
      e1.employee_id as employeeid,
      e2.project_id as projectid,
      e2.project_name as projectname
	from employee e1
left join 
employee_project e2
on e1.employee_id=e2.employee_id;

-- Display employees and projects using RIGHT JOIN to include projects without employees.
select
      e2.project_id as projectid,
      e2.project_name as projectname,
      e2.employee_id as employeeid,
      e1.first_name as firstname,
      e1.last_name as lastname
from employee e1
right join
employee_project e2
on e1.employee_id=e2.employee_id;

-- Get all employees and their projects using FULL OUTER JOIN (simulate with UNION).
select
      e2.project_id as projectid,
      e2.project_name as projectname,
      e2.employee_id as employeeid,
      e1.first_name as firstname,
      e1.last_name as lastname
from employee e1
left join
employee_project e2
on e1.employee_id=e2.employee_id
union
select
      e2.project_id as projectid,
      e2.project_name as projectname,
      e2.employee_id as employeeid,
      e1.first_name as firstname,
      e1.last_name as lastname
from employee e1
right join
employee_project e2
on e1.employee_id=e2.employee_id;

-- Find employees who share the same project.
select
      e1.employee_id as employeeid,
	  e1.first_name as firstname,
      e1.last_name as lastname,
      e2.project_id as projectid,
      e2.project_name as projectname,
      count(e2.project_id ) over(partition by e2.project_id ) as "no_of_emp"  
from employee e1
left join
employee_project e2
on e1.employee_id=e2.employee_id
where e2.project_name is not null;

-- Retrieve employees who are working on more than project.
select
  *
from (
  select
    e1.employee_id,
    count(e1.employee_id) over (partition by e1.employee_id) as totalcount,
    e1.department,
    e2.project_name
  from employee e1
  left join employee_project e2
    on e1.employee_id = e2.employee_id
) t
where totalcount >= 2;

--  Find departments where the number of employees is between 5 and 10
--  and order them by total salary spent.
select
	 *
from(
select
      department,
      count(employee_id) over(partition by department ) as totalemployee,
      sum(salary) over(partition by department) as totalsalary
from employee
)t where totalemployee >= 5 and totalemployee <=10
union  
select
	 *
from(
select
      department,
      count(employee_id) over(partition by department ) as totalemployee,
      sum(salary) over(partition by department) as totalsalary
from employee
)t where totalemployee >= 5 and totalemployee <=10
order by totalsalary asc;


select
  department,
  count(employee_id) as totalemployee,
  sum(salary) as totalsalary
from employee
group by department
having count(employee_id) between 5 and 10
order by totalsalary asc;

--   Count the number of employees in each working location
--   and filter those where the count is an even number.
select
      location,
      count(employee_id) as totalemployee
from employee
group by location
having count(employee_id)%2=0;
      
-- Find locations where the sum of salaries is a multiple of 50000
-- and order them alphabetically.

select
     location,
     sum(salary) as totalsalary
from employee
group by location
having sum(salary)%50000=0
order by location;

-- Group employees by blood group 
-- and filter where the total number of male employees is more than female employees.

select
  blood_group
from employee
group by blood_group
having
  sum(gender = 'male') > sum(gender = 'female');


-- List departments having employees with an average age below 30
-- and experience above 5 years.
desc employee;	
select
      deptname,
      avg(timestampdiff(year, dob, curdate())) as average
from employee
where work_experience > 5
group by deptname
having avg(timestampdiff(year, dob, curdate())) < 30 ;

-- Show designations where the highest salary is less than the lowest salary of another group.
-- ??? not solve

--  Count employees per zipcode with a salary greater than 60000
--  and filter those with more than 2 such employees.

select
      count(id) as totalemp,
      zip
from employee
where salary > 60000
group by zip
having count(id) > 2 ;    


-- Group by deptname
-- and filter those where the maximum experience is an odd number.
select
      deptname,
      max(work_experience) as maxexperience
from employee
group by deptname
having max(work_experience)%2 != 0;

-- List employees whose first name ends with a vowel
-- and salary is greater than the average.
select 
	  *
from employee e
where (firstname like '%a'
   or firstname like '%e'
   or firstname like '%i'
   or firstname like '%o'
   or firstname like '%u'
   )
   and salary > (select avg(salary) from employee);

-- Count the number of employees with mobile numbers ending in '99'
-- and group them by designation.
select
      job_title,
      count(*) as totalcount
from  employee
where mobileno like '%99'
group by job_title;

--  Retrieve locations having
--  at least one employee per gender and more than 3 job roles.

select
  location,
  sum(gender = 'male') as male_count,
  sum(gender = 'female') as female_count
from employee
group by location
having sum(gender = 'male') >= 1 and sum(gender = 'female') >= 1 and  count(distinct job_title) > 3;

-- Find departments where the combined length of all first names exceeds 20 characters.
select
  deptname
from employee
group by deptname
having sum(length(firstname)) > 20;


-- Show job titles grouped by gender
-- where the average salary difference between genders is above 20000.
select
  job_title
from employee
group by job_title
having
  abs(
    avg(case when gender = 'male' then salary end)
    -
    avg(case when gender = 'female' then salary end)
  ) > 20000;

-- Find departments where the number of unique designations is more than 4.
select 
     department,
     count(job_title) as totaldesignation
from employee
group by department
having count(job_title) > 4;

--  List employees with job roles ending in ‘nt’ 
--  and with more than 5 years of experience.
select
     job_title,
     work_experience
from employee
where job_title like "%nt%" and work_experience > 5;

-- Show departments having more than 3 employees
-- and salary above 50000.

select 
      deptname,
      count(id) totalemployee
from employee
where salary > 50000
group by deptname
having count(id) > 3;

--  Find working locations where the average number
--  of letters in last names is more than 5.
select
      round(avg(length(lastname)),1) as lastnameavg,
      location
from employee
group by location
having round(avg(length(lastname)),1) > 5;

--  Group employees by job 
-- and list those where total experience of all employees is between 5 and 15.
select
      id,
      job_title,
      count(id) over(partition by job_title) as totalemp
from employee
where work_experience >= 5 and work_experience <= 15;

-- Count employees in locations whose names end with a consonant and order by count descending
select
      location,
      count(lastname)
from employee
where (lastname not like '%a'
   and lastname not like '%e' 
   and lastname not like '%i' 
   and lastname not like '%o'
   and lastname not like '%u')
group by location
order by count(lastname) desc;

-- Retrieve employees born in months starting with 'J'
-- and group by gender.

select
     monthname(dob) as monthname,
     count(gender='male') as malecount,
     count(gender='female') as femalecount
from employee
where monthname(dob) like 'J%'
group by monthname(dob);

-- List departments where average experience is an integer
-- and salary is a multiple of 5000.
select
      deptname,
      avg(work_experience) as avgexperience,
      sum(salary) as totalsalary
from employee
group by deptname
having
  avg(work_experience) = floor(avg(work_experience))
  and sum(salary) % 5000 = 0;

-- Group by designation
-- and display only those where the number of employees is a prime number.
select
     job_title as designation,
     count(*) as totalemployee
from employee
group by job_title
having count(*) in (2,3,5,7);

--  Find employees whose first and last names start with the same letter
--  and group by location.

select
     location,
     count(*) as total
from employee
where left(firstname,1)=left(lastname,1)
group by location;

--  Find departments where the length of the deptname is a perfect square.

select
	 deptname,
     length(deptname) as len
from employee
group by deptname
having sqrt(length(deptname))=floor(sqrt(length(deptname)));

--  List job titles that have more than one employee
--  and whose total salary ends in ‘000’.
select
     job_title as designation,
     count(*) as total
from employee
where salary like '%000'
group by job_title
having count(*) > 1;
     
-- Show departments with the highest diversity in job roles.
select
      deptname,
      count(job_title) as total
from employee
group by deptname
having count(job_title)
order by count(job_title) desc
limit 1;

-- Count working locations where all employees have different blood groups.
SELECT
      location,
      SUM(CASE WHEN blood_group = 'o+'  THEN 1 ELSE 0 END) AS `total-o+`,
      SUM(CASE WHEN blood_group = 'a+'  THEN 1 ELSE 0 END) AS `total-a+`,
      SUM(CASE WHEN blood_group = 'b+'  THEN 1 ELSE 0 END) AS `total-b+`,
      SUM(CASE WHEN blood_group = 'ab+' THEN 1 ELSE 0 END) AS `total-ab+`,
      SUM(CASE WHEN blood_group = 'o-'  THEN 1 ELSE 0 END) AS `total-o-`,
      SUM(CASE WHEN blood_group = 'a-'  THEN 1 ELSE 0 END) AS `total-a-`,
      SUM(CASE WHEN blood_group = 'b-'  THEN 1 ELSE 0 END) AS `total-b-`,
      SUM(CASE WHEN blood_group = 'ab-' THEN 1 ELSE 0 END) AS `total-ab-`
FROM employee
GROUP BY location
HAVING COUNT(*) = COUNT(DISTINCT blood_group);

-- Find locations where the alphabetical order of job titles is in strict ascending order.
-- ??

--  Group employees by job
--  and filter where the name of the job starts and ends with the same letter.
select 
     job_title
from employee
where left(job_title,1)=right(job_title,1)
group by job_title;

-- Count job roles per location 
-- where employees have worked more than 5 years.
select     
	 location,
     count(job_title) as total
from employee
where datediff(jod,curdate()/365) > 1
group by location;

--  Retrieve employees with dob in even-numbered years
--  and group by designation.
select
      job_title
from employee
where year(dob)%2=0
group by job_title;

-- Group employees by zipcode where maximum salary is divisible by 3
-- and greater than 75000.
select
      zip,
      max(salary) as maximum
from employee
group by zip
having max(salary)%3=0 and max(salary)>75000;





