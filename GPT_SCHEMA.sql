create database employee_schema;
use employee_schema;

-- Employee Table
CREATE TABLE Employee (
employee_id INT PRIMARY KEY AUTO_INCREMENT,
first_name VARCHAR(50),
last_name VARCHAR(50),
email VARCHAR(100),
phone VARCHAR(15),
department VARCHAR(50),
job_title VARCHAR(50),
salary DECIMAL(10,2),
hire_date DATE,
location VARCHAR(50)
);
-- Employee_Project Table
CREATE TABLE Employee_Project (
emp_proj_id INT PRIMARY KEY AUTO_INCREMENT,
employee_id INT,
project_id INT,
project_name VARCHAR(100),
role VARCHAR(50),
allocation_percentage INT,
start_date DATE,
end_date DATE,
project_status VARCHAR(30),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT fk_emp
FOREIGN KEY (employee_id)
REFERENCES Employee(employee_id)
);

INSERT INTO Employee
(employee_id, first_name, last_name, email, phone, department, job_title, salary, hire_date, location)
VALUES
(1,'Amit','Sharma','amit.sharma@company.com','9876543210','IT','Software Engineer',65000,'2019-03-12','Bangalore'),
(2,'Priya','Verma','priya.verma@company.com','9876543211','HR','HR Manager',70000,'2018-07-19','Delhi'),
(3,'Rahul','Singh','rahul.singh@company.com','9876543212','Finance','Accountant',55000,'2020-01-10','Mumbai'),
(4,'Sneha','Patel','sneha.patel@company.com','9876543213','IT','Backend Developer',72000,'2019-11-25','Ahmedabad'),
(5,'Arjun','Mehta',null,'9876543214',null,null,50000,'2021-06-15','Pune'),

(6,'Neha','Kumar','neha.kumar@company.com',NULL,'IT','Frontend Developer',68000,'2020-02-20','Bangalore'),
(7,'Rohit','Gupta','rohit.gupta@company.com','9876543216','IT','DevOps Engineer',NULL,'2018-09-10','Hyderabad'),
(8,'Anjali',null,'anjali.iyer@company.com',null,'Marketing',null,52000,'2021-04-18','Chennai'),
(9,'Vikas','Malhotra','vikas.m@company.com',NULL,'Finance','Financial Analyst',75000,'2017-08-05','Delhi'),
(10,'Pooja',null,null,'9876543219','HR','Recruiter',48000,'2022-01-11',null),

(11,'Suresh','Reddy','suresh.r@company.com','9876543220','IT','Data Engineer',82000,'2016-05-30','Hyderabad'),
(12,'Kiran','Joshi','kiran.j@company.com','9876543221','Admin','Office Manager',45000,'2019-12-01','Mumbai'),
(13,'Manish','Agarwal',null,NULL,null,null,90000,'2015-04-21',null),
(14,'Divya','Kapoor','divya.k@company.com','9876543223','Marketing','Content Writer',46000,'2021-09-14','Delhi'),
(15,'Ravi','Das','ravi.d@company.com','9876543224','IT','QA Engineer',60000,'2020-10-09','Kolkata'),

(16,'Meena',null,null,NULL,'Finance','Auditor',78000,'2016-06-18','Chandigarh'),
(17,'Ajay','Yadav','ajay.y@company.com','9876543226','IT','Full Stack Developer',85000,'2018-02-27','Noida'),
(18,'Kavita','Bansal','kavita.b@company.com','9876543227','HR',null,42000,'2022-03-05','Gurgaon'),
(19,'Nitin','Jain','nitin.j@company.com',NULL,'IT','System Administrator',67000,'2019-07-07','Indore'),
(20,'Swati','Mishra','swati.m@company.com','9876543229','Admin','Admin Executive',40000,'2021-08-01','Bhopal'),

(21,'Aakash','Pandey','aakash.p@company.com','9876543230','IT','Cloud Engineer',90000,'2017-11-23','Bangalore'),
(22,'Ritu','Saxena','ritu.s@company.com',NULL,'Marketing','Brand Manager',null,'2016-09-19','Mumbai'),
(23,'Deepak','Thakur','deepak.t@company.com','9876543232','Finance','Tax Consultant',72000,'2018-01-03','Bangalore'),
(24,'Pankaj','Arora','pankaj.a@company.com','9876543233','Sales','Business Analyst',83000,'2019-04-17','Delhi'),
(25,'Sunita','Roy','sunita.r@company.com',NULL,'HR','Training Lead',76000,'2015-12-29','Kolkata'),

(26,'Mohit','Soni','mohit.s@company.com','9876543235','IT','Mobile App Developer',69000,'2020-06-06','Jaipur'),
(27,'Rina','Ghosh','rina.g@company.com','9876543236','Marketing','Social Media Manager',51000,'2021-02-14','Kolkata'),
(28,'Tarun','Khanna','tarun.k@company.com',NULL,'Finance','Risk Analyst',81000,'2017-03-30','Delhi'),
(29,'Alok','Srivastava','alok.s@company.com','9876543238','IT','Technical Lead',98000,'2014-10-10','Lucknow'),
(30,'Nisha','Malik','nisha.m@company.com','9876543239','HR','HR Business Partner',92000,'2016-08-08','Noida'),

-- remaining employees with lighter data
(31,'Employee','31',NULL,NULL,'IT','Developer',60000,'2021-01-01','Bangalore'),
(32,'Employee','32',NULL,NULL,'IT','Developer',60000,'2021-01-02','Bangalore'),
(33,'Employee','33',NULL,NULL,'Sales','Sales Rep',45000,'2021-01-03','Mumbai'),
(34,'Employee','34',NULL,NULL,'Sales','Sales Rep',45000,'2021-01-04','Mumbai'),
(35,'Employee','35',NULL,NULL,'HR','HR Exec',42000,'2021-01-05','Delhi'),
(36,'Employee','36',NULL,NULL,'HR','HR Exec',42000,'2021-01-06','Delhi'),
(37,'Employee','37',NULL,NULL,'Finance','Analyst',70000,'2021-01-07','Chennai'),
(38,'Employee','38',NULL,NULL,'Finance','Analyst',70000,'2021-01-08','Chennai'),
(39,'Employee','39',NULL,NULL,'Admin','Admin',38000,'2021-01-09','Pune'),
(40,'Employee','40',NULL,NULL,'Admin','Admin',38000,'2021-01-10','Pune'),
(41,'Employee','41',NULL,NULL,'IT','Support Engineer',50000,'2021-01-11','Hyderabad'),
(42,'Employee','42',NULL,NULL,'IT','Support Engineer',50000,'2021-01-12','Hyderabad'),
(43,'Employee','43',NULL,NULL,'Marketing','Executive',47000,'2021-01-13','Kochi'),
(44,'Employee','44',NULL,NULL,'Marketing','Executive',47000,'2021-01-14','Kochi'),
(45,'Employee','45',NULL,NULL,'IT','Intern',25000,'2022-06-01','Bangalore'),
(46,'Employee','46',NULL,NULL,'IT','Intern',25000,'2022-06-01','Bangalore'),
(47,'Employee','47',NULL,NULL,'Sales','Intern',22000,'2022-06-01','Mumbai'),
(48,'Employee','48',NULL,NULL,'HR','Intern',22000,'2022-06-01','Delhi'),
(49,'Employee','49',NULL,NULL,'Finance','Intern',22000,'2022-06-01','Chennai'),
(50,'Employee','50',NULL,NULL,'Admin','Intern',22000,'2022-06-01','Pune');

INSERT INTO Employee_Project
(emp_proj_id, employee_id, project_id, project_name, role,
 allocation_percentage, start_date, end_date, project_status, created_at)
VALUES
-- employee working on MULTIPLE projects
(1,1,205,'CRM Modernization','Backend Developer',60,'2022-01-10',NULL,'Active',CURRENT_TIMESTAMP),
(2,1,203,'Data Warehouse','Data Contributor',40,'2022-03-01',NULL,'Active',CURRENT_TIMESTAMP),

(3,2,204,'HR Automation','HR Lead',70,'2021-06-01','2022-12-31','Completed',CURRENT_TIMESTAMP),
(4,2,207,'Marketing Analytics','HR Consultant',30,'2022-02-01',NULL,'Active',CURRENT_TIMESTAMP),

(5,3,203,'Data Warehouse','Accountant',50,'2022-01-15',NULL,'Active',CURRENT_TIMESTAMP),

(6,4,201,'ERP Revamp','Backend Developer',100,'2021-09-01',NULL,'Active',CURRENT_TIMESTAMP),
(7,4,209,'Cyber Security','Security Reviewer',20,'2022-06-01',NULL,'Active',CURRENT_TIMESTAMP),

(8,5,205,'CRM Modernization','Sales Consultant',50,'2021-10-01','2022-08-31','Completed',CURRENT_TIMESTAMP),

(9,6,208,'Internal Tools','Frontend Developer',60,'2022-04-01',NULL,'Active',CURRENT_TIMESTAMP),
(10,6,202,'Mobile App','UI Developer',40,'2022-05-15',NULL,'Active',CURRENT_TIMESTAMP),

(11,7,206,'Cloud Migration','DevOps Engineer',100,'2020-05-01','2023-01-01','Completed',CURRENT_TIMESTAMP),

(12,8,207,'Marketing Analytics','SEO Specialist',70,'2022-02-10',NULL,'Active',CURRENT_TIMESTAMP),

(13,9,203,'Data Warehouse','Financial Analyst',80,'2022-01-01',NULL,'Active',CURRENT_TIMESTAMP),
(14,9,209,'Cyber Security','Audit Reviewer',20,'2022-07-01',NULL,'Active',CURRENT_TIMESTAMP),

(15,10,204,'HR Automation','Recruiter',100,'2022-05-01',NULL,'Active',CURRENT_TIMESTAMP),

(16,11,203,'Data Warehouse','Data Engineer',100,'2020-01-01',NULL,'Active',CURRENT_TIMESTAMP),
(17,11,206,'Cloud Migration','Platform Engineer',30,'2021-04-01',NULL,'Active',CURRENT_TIMESTAMP),

(18,12,208,'Internal Tools','Office Manager',NULL,'2019-02-01','2019-06-30','Completed',CURRENT_TIMESTAMP),

(19,13,205,'CRM Modernization','Sales Manager',70,'2021-10-01','2022-10-31','Completed',CURRENT_TIMESTAMP),

(20,14,207,'Marketing Analytics','Content Writer',50,'2022-03-01',NULL,'Active',CURRENT_TIMESTAMP),

(21,15,201,'ERP Revamp','QA Engineer',60,'2022-01-20',NULL,'Active',CURRENT_TIMESTAMP),

(22,16,209,'Cyber Security','Auditor',NULL,'2018-01-01','2018-12-31','Completed',CURRENT_TIMESTAMP),

(23,17,202,'Mobile App','Full Stack Developer',100,'2020-06-01',NULL,'Active',CURRENT_TIMESTAMP),
(24,17,208,'Internal Tools','API Developer',40,'2021-09-01',NULL,'Active',CURRENT_TIMESTAMP),

(25,18,204,'HR Automation',NULL,30,'2022-02-01',NULL,'Active',CURRENT_TIMESTAMP),

(26,19,208,'Internal Tools','System Admin',80,'2021-03-01',NULL,'Active',CURRENT_TIMESTAMP),

(27,20,208,'Internal Tools','Admin Executive',NULL,'2022-02-01',NULL,'Active',CURRENT_TIMESTAMP),

(28,21,206,'Cloud Migration','Cloud Engineer',100,'2020-08-01',NULL,'Active',CURRENT_TIMESTAMP),

(29,22,207,'Marketing Analytics','Brand Manager',90,'2019-04-01','2020-03-31','Completed',CURRENT_TIMESTAMP),

(30,23,203,'Data Warehouse','Tax Consultant',NULL,'2019-01-01','2019-12-31','Completed',CURRENT_TIMESTAMP),

(31,24,205,'CRM Modernization','Business Analyst',60,'2021-10-01',NULL,'Active',CURRENT_TIMESTAMP),

(32,25,204,'HR Automation','Training Lead',NULL,'2018-05-01','2019-05-01','Completed',CURRENT_TIMESTAMP),

(33,26,202,'Mobile App','Mobile Developer',100,'2021-07-01',NULL,'Active',CURRENT_TIMESTAMP),

(34,27,207,'Marketing Analytics','Social Media Manager',60,'2022-03-01',NULL,'Active',CURRENT_TIMESTAMP),

(35,28,203,'Data Warehouse','Risk Analyst',50,'2022-04-01',NULL,'Active',CURRENT_TIMESTAMP),

(36,29,201,'ERP Revamp','Technical Lead',100,'2019-09-01',NULL,'Active',CURRENT_TIMESTAMP),

(37,30,204,'HR Automation','HR Business Partner',NULL,'2018-01-01','2019-12-31','Completed',CURRENT_TIMESTAMP),
(38,null,208,'Internal Tools',NULL,null,null,null,null,null),
(39,null,202,'Mobile App',NULL,null,null,null,null,null),
(40,null,205,'CRM Modernization',NULL,null,null,null,null,null),
(41,null,204,'HR Automation',NULL,null,null,null,null,null);

truncate table employee_project;
