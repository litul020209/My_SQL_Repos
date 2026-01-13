-- create databse 
create database employee_fp10;


-- show list of all available databse
show databases;


-- use any database for working
use  employee_fp10;


-- check current database
select database();



-- create table with employee name 
create table employee
(
id int primary key,
firstname varchar(100) not null,
lastname varchar(100) not null,
email varchar(100) not null unique,
mobileno bigint not null unique,
deptid int not null,
deptname varchar(100) not null,
dob date not null,
jod date not null,
gender varchar(10) not null,
blood_group varchar(10) not null,
salary float not null,
location varchar(100) not null,
zip int not null
);


-- table structure
desc employee;


-- insert the data into employee table
insert into employee
values(
1000,
'anil',
'p',
'anil@gmail.com',
9874561230,
101,
'development',
'1998-02-16',
'2023-8-11',
'male',
'AB+ve',
154000,
'kamareddy',
503111
);


-- insert the data again  into employee table
insert into employee
values(
1001,
'karan',
'r',
'karan@gmail.com',
6678346702,
101,
'testing',
'1998-02-16',
'2023-8-11',
'male',
'B+ve',
250000,
'bengaluru',
601234
);


-- insert the data again  into employee table
insert into employee
values(
1002,
'ram',
's',
'ram@gmail.com',
9978346702,
102,
'datateam',
'1999-03-08',
'2024-04-06',
'male',
'O+ve',
145000,
'hyderbad',
5000138
);

-- insert the data again  into employee table
insert into employee
values(
1003,
'srilekha',
'p',
'sri@gmail.com',
7482156702,
100,
'development',
'2000-02-01',
'2024-07-18',
'female',
'A+ve',
170000,
'pune',
801234
);



-- insert the data again  into employee table
insert into employee
values(
1004,
'samanta',
'n',
'sam@gmail.com',
9876542309,
101,
'testing',
'1997-02-10',
'2019-02-11',
'female',
'O+ve',
200000,
'noida',
420010
);



-- insert the data again  into employee table
insert into employee
values(
1005,
'litul',
'v',
'litul@gmail.com',
9876545120,
100,
'development',
'2003-02-02',
'2024-06-24',
'male',
'B+ve',
200000,
'bhubaneswar',
751234
);



-- insert the data again  into employee table
insert into employee
values(
1006,
'alok',
'd',
'alok@gmail.com',
8876545120,
101,
'testing',
'1998-12-22',
'2023-03-15',
'male',
'B+ve',
220000,
'chennai',
351234
);



-- insert the data again  into employee table
insert into employee
values(
1007,
'kriti',
'd',
'kriti@gmail.com',
7764230961,
102,
'datateam',
'1998-10-22',
'2023-03-11',
'female',
'A+ve',
225000,
'chennai',
351234
);



-- insert the data again  into employee table
insert into employee
values(
1008,
'sneha',
'k',
'sneha@gmail.com',
7798410961,
103,
'cybersecurity',
'2000-10-12',
'2022-11-22',
'female',
'AB+ve',
210000,
'kolkata',
851234
);



-- insert the data again  into employee table
insert into employee
values(
1009,
'ronal',
'r',
'ronal@gmail.com',
6745880912,
103,
'cybersecurity',
'2001-02-19',
'2018-11-12',
'male',
'O+ve',
300000,
'bhopal',
695123
);

-- insert the data again  into employee table
insert into employee
values(
1010,
'ashish',
'b',
'ashis@gmail.com',
7894325180,
104,
'ai',
'2002-11-03',
'2022-08-19',
'male',
'AB+ve',
350000,
'vizag',
501382
);

-- insert the data again  into employee table
insert into employee
values(
1011,
'nidhi',
'b',
'nidhi@gmail.com',
8967453210,
104,
'ai',
'2002-10-03',
'2022-08-11',
'female',
'AB+ve',
350000,
'mumbai',
501234
);


-- show table data 
select * from employee;


-- show particular column data from employee table
select id,firstname from employee;


-- aliasing to the column name
select id as emp_id, firstname as emp_name from employee;

-- sahme also u give in like
select id as "emp_id", firstname as "emp_name" from employee;


-- delete table from the employee_fp10 database
DROP TABLE employee;


-- show tables in employee_fp10 database
SHOW TABLES;


 -- duplicate table of employee
create table employee2 like employee;  -- this is create the whole structure exact how columns are structure in the table but no data transfer to employee2.

insert into employee2
select * from employee;                -- after copy the structure this comand take all data from employee to employee2.

desc employee2;


select* from employee2;    

-- duplicate table for temporary purpose
create temporary table employee3 like employee;
insert into employee3
select * from  employee;

desc employee3;

select * from employee3;


-- updatae the column data from table in database with out using condtion it cannot be roll back directly.
update employee 
set salary=salary+1000;


select salary from employee;

update employee 
set salary=salary-1000;


-- with condition we use where
update employee 
set salary=salary+1000
where id=1000;


-- delete the employee data if you not maintion the condition all the data that is rows of table will be deleted.
delete from employee
where id=1011;


select* from employee; 

-- truncat , if you use truncate also then also table all rows  data are deleted and it can't be rool back
truncate table employee;

-- drop comand using it entire table will be deleted from the database but in truncat and delete with out condition only datas are deleted but not structure.
drop table employee;

create table employee (
  id int primary key,
  firstname varchar(100) null,
  lastname varchar(100) null,
  email varchar(100) unique,
  mobileno bigint,
  deptid int,
  deptname varchar(100),
  work_experience int,
  dob date,
  jod date,
  job_title varchar(50),
  gender varchar(10),
  blood_group varchar(10) not null,
  salary float not null,
  location varchar(100) not null,
  zip int not null
);




insert into employee values
(1,'rahul','sharma','rahul1@mail.com',9876543210,10,'it',5,'1995-02-10','2020-01-15','engineer','male','o+',55000,'hyderabad',500001),
(2,'anita','verma','anita2@mail.com',9876543211,20,'hr',3,'1997-03-12','2021-02-10','analyst','female','a+',42000,'bangalore',560001),
(3,'rohit',null,'rohit3@mail.com',9876543212,10,'it',7,'1992-07-18','2018-06-01','senior engineer','male','b+',72000,'pune',411001),
(4,null,'patel','patel4@mail.com',9876543213,30,'finance',10,'1989-01-25','2015-04-12','manager','male','ab+',95000,'mumbai',400001),
(5,'sneha','iyer','sneha5@mail.com',null,20,'hr',2,'1999-11-05','2022-07-01','recruiter','female','o-',38000,'chennai',600001),

(6,'amit','kumar','amit6@mail.com',9876543216,10,'it',4,'1996-09-09','2020-09-20','engineer','male','a+',52000,'hyderabad',500002),
(7,'neha',null,'neha7@mail.com',9876543217,40,'sales',6,'1994-05-14','2019-03-18','executive','female','b+',48000,'delhi',110001),
(8,'vikas','singh','vikas8@mail.com',9876543218,30,'finance',8,'1993-12-01','2017-08-10','analyst','male','o+',65000,'mumbai',400002),
(9,'pooja','mehta','pooja9@mail.com',null,20,'hr',1,'2000-06-21','2023-01-05','hr executive','female','a-',32000,'pune',411002),
(10,'arjun','reddy','arjun10@mail.com',9876543220,10,'it',9,'1991-04-11','2016-02-14','tech lead','male','ab-',88000,'hyderabad',500003),

(11,'kiran','naik','kiran11@mail.com',9876543221,40,'sales',5,'1995-10-10','2020-11-01','manager','male','b-',60000,'bangalore',560002),
(12,null,'das','das12@mail.com',9876543222,30,'finance',12,'1988-08-08','2012-07-15','senior manager','female','o+',110000,'kolkata',700001),
(13,'manish','gupta','manish13@mail.com',9876543223,10,'it',6,'1994-02-20','2019-05-10','developer','male','a+',58000,'noida',201301),
(14,'swati','joshi','swati14@mail.com',null,20,'hr',4,'1996-01-30','2020-10-12','hr analyst','female','b+',45000,'indore',452001),
(15,'deepak','malhotra','deepak15@mail.com',9876543225,50,'admin',15,'1985-03-05','2010-01-01','admin head','male','o-',120000,'delhi',110002),

(16,'nisha','kulkarni','nisha16@mail.com',9876543226,40,'sales',3,'1998-09-09','2022-03-01','sales exec','female','ab+',40000,'pune',411003),
(17,'ravi','teja','ravi17@mail.com',9876543227,10,'it',2,'1999-07-19','2022-06-15','junior dev','male','o+',35000,'hyderabad',500004),
(18,'sonal',null,'sonal18@mail.com',9876543228,30,'finance',7,'1993-11-23','2018-09-01','accountant','female','a+',62000,'jaipur',302001),
(19,'akash','roy','akash19@mail.com',null,40,'sales',5,'1996-04-17','2020-01-20','sales lead','male','b+',56000,'kolkata',700002),
(20,'meena','rathore','meena20@mail.com',9876543230,20,'hr',9,'1991-12-02','2016-08-08','hr manager','female','o+',78000,'bhopal',462001),

-- continuing pattern
(21,'sachin','pandey','sachin21@mail.com',9876543231,10,'it',11,'1990-01-01','2014-02-02','architect','male','ab+',130000,'noida',201302),
(22,'priya','shah','priya22@mail.com',null,30,'finance',4,'1997-06-06','2021-04-01','finance exec','female','a-',46000,'ahmedabad',380001),
(23,'varun','kapoor','varun23@mail.com',9876543233,40,'sales',6,'1995-05-05','2019-09-09','area manager','male','b+',69000,'gurgaon',122001),
(24,null,'chopra','chopra24@mail.com',9876543234,50,'admin',8,'1992-08-18','2017-01-10','admin exec','female','o+',52000,'delhi',110003),
(25,'anmol','khanna','anmol25@mail.com',9876543235,10,'it',1,'2001-03-15','2023-02-01','intern','male','a+',20000,'chandigarh',160001);


-- aggrigate function
select count(salary) from employee;

select max(salary) from employee;

select min(salary) from employee;

select avg(salary) from employee;

select sum(salary) from employee;


-- order by ascending or descding order
select id from employee 
order by id;

select id,salary from employee  
order by 2;                     -- here the 2 dedicate to salarya and 1 dedicate to id what your choice which column you want then you put the value either 1 or 2 .

-- group by
select deptname, count(deptname) 
from employee
group by deptname;

select gender , count(gender) 
from employee
group by gender;

select deptname,max(salary), min(salary)
from employee
group by deptname;

-- having clause
select deptname, count(deptname) as totalcount
from employee
where salary >= 50000
group by deptname having totalcount >= 2;


-- distnict clauses
select salary from employee order by salary asc;
select distinct salary from employee order by salary asc;

-- limit clause
select * from employee limit 5;
select distinct firstname,lastname, salary from employee 
order by salary desc limit 5;

-- q
select deptname,
count(if(gender='male',1,NULL)) as males,
count(if(gender='female',1,NULL)) as females,
count(gender) as totalcount
from employee
group by deptname;



use interview_prep;
show tables;
select * from employee;
select * from employee_project;
select 
      e1.employee_id,
      e1.first_name,
      e2.project_id,
      e2.project_name
from employee e1
cross join
employee_project e2
on e1.employee_id=e2.employee_id;

/* working with null */

select isnull(Null) ;
select isnull(0);
select isnull("") ;
select ifnull(null,10);
select ifnull(10,20);
select coalesce(null,null,3,4);
select coalesce(3,4,null,null);

delimiter //
create procedure get_details(in myid int)
begin
select * from employee where employee_id=myid;
end //
delimiter;

call get_details(1);


-- get the employee details where emp salary more than avg salary 


-- 

delimiter //
create procedure get_details(in myid int)
begin
select * from employee where employee_id=myid;
end //
delimiter;

call get_details(1);

DROP PROCEDURE IF EXISTS get_details;
DELIMITER //
CREATE PROCEDURE get_details(IN myid INT)
BEGIN
    SELECT * FROM employee WHERE employee_id = myid;
END //
DELIMITER ;
CALL get_details(1);

delimiter //
create procedure get_salary(in salary int)
begin
     if salary >= 20000 and salary <= 50000 then
        select "low";
	elseif salary >= 50000 and salary <= 70000 then
        select "mid";
	else
        select "high";
	end if;
end //
delimiter ;
call get_salary(80000);



delimiter //
create procedure while_loop()
begin
     declare i int default 1;
     while i <= 6
     do
       select i;
       set i= i+1;
	 end while;
end //
delimiter ;
call while_loop();



delimiter //
create procedure repeat_loop()
begin
     declare i int default 1;
     repeat 
       select i;
       set i= i+1;
	 until i >7
	 end repeat;
end //
delimiter ;
call repeat_loop();

delimiter //
create function func1()
returns bigint
deterministic
begin
     return 1000000000;
end //
delimiter ;
select func1();









































































































































































































-- number function
select ceil(1.23)  as bigger;
select floor(1.23)  as smaller;
select round(1.23)  as lower;
select pow();





-- select  max();
-- 

select rand();
select ceil(rand()*100);
select pi();
select greatest(1,2,3,4,5,6,7,8);
select least(1,2,3,4,5,6);
select abs(-10);

-- date and time 
select curdate();
select curtime();
select current_date();
select current_time();
select sysdate();
select current_timestamp();
select now();
select date(curdate());
select month(curdate());
select year(curdate());
select day(curdate());
select dayname(curdate());
select monthname(curdate());
select dayofmonth(curdate());
select dayofyear(curdate());
select dayofweek(curdate());

-- date format
select hour(curtime());
select minute(curtime());
select second(curtime());
select date_format(sysdate(), "%Y");
select date_format(sysdate(), "%m");
select date_format(sysdate(), "%H");
select date_format(sysdate(), "%S");
select date_format(sysdate(), "%i");

-- date diff if you give negative in add then it sub viceversa.
select floor(datediff(curdate(),"2003-02-02")/365) as age;
select date_add(curdate(), interval 10 day);
select date_add(curdate(), interval 10 year);
select date_sub(curdate(), interval 10 year);
select date_sub(curdate(), interval 10 month);

-- string function
select length(" Litul");
select char_length("  litul");
select ltrim("  litul  ");
select rtrim("  litul  ");
select trim("  litul    ");
select upper("litul");
select lower("litul");
select ucase("litul");
select lcase("litul");


-- binary octal hexadecimal
select bin(123) as "binaray";
select oct(123) as "octal";
select hex(123) as "hexadecimal";
select mod(10,20) as reminder;














/* join */
use salesdb;
show tables;

      
      










