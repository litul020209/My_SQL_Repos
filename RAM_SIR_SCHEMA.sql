-- Create Database
CREATE DATABASE interview_prep;
USE interview_prep;
-- Create the following tables:
-- =====================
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
-- Products Table
CREATE TABLE Products (
product_id INT PRIMARY KEY AUTO_INCREMENT,
product_name VARCHAR(100),
category VARCHAR(50),
brand VARCHAR(50),
cost_price DECIMAL(10,2),
selling_price DECIMAL(10,2),
stock_quantity INT,
supplier_name VARCHAR(100),
created_date DATE,
status VARCHAR(20)
);
-- Orders Table
CREATE TABLE Orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
order_date DATE,
customer_name VARCHAR(100),
customer_email VARCHAR(100),
customer_phone VARCHAR(15),
product_id INT,
quantity INT,
order_amount DECIMAL(10,2),
order_status VARCHAR(30),
payment_mode VARCHAR(30),
CONSTRAINT fk_order_product
FOREIGN KEY (product_id)
REFERENCES Products(product_id)
);
-- Sales Table
CREATE TABLE Sales (
sales_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
product_id INT,
sales_date DATE,
quantity_sold INT,
unit_price DECIMAL(10,2),
total_sales DECIMAL(10,2),
discount DECIMAL(5,2),
profit DECIMAL(10,2),
region VARCHAR(50),
CONSTRAINT fk_sales_order
FOREIGN KEY (order_id)
REFERENCES Orders(order_id),
CONSTRAINT fk_sales_product
FOREIGN KEY (product_id)
REFERENCES Products(product_id)
);
-- Set the database:
-- ==============

-- Insert the data into tables one by one
-- =============================
-- Employee (50 rows)
INSERT INTO Employee VALUES
(1,'Emp1','LN1','emp1@company.com','9000000001','IT','Engineer',30500,'2018-01-02','Hyde
rabad'),
(2,'Emp2','LN2','emp2@company.com','9000000002','HR','Analyst',31000,'2018-01-03','Bang
alore'),
(3,'Emp3','LN3','emp3@company.com','9000000003','Finance','Manager',31500,'2018-01-04',
'Chennai'),
(4,'Emp4','LN4','emp4@company.com','9000000004','Sales','Lead',32000,'2018-01-05','Pune
'),
(5,'Emp5','LN5','emp5@company.com','9000000005','IT','Engineer',32500,'2018-01-06','Hyde
rabad'),
(6,'Emp6','LN6','emp6@company.com','9000000006','HR','Analyst',33000,'2018-01-07','Bang
alore'),
(7,'Emp7','LN7','emp7@company.com','9000000007','Finance','Manager',33500,'2018-01-08'
,'Chennai'),
(8,'Emp8','LN8','emp8@company.com','9000000008','Sales','Lead',34000,'2018-01-09','Pune
'),
(9,'Emp9','LN9','emp9@company.com','9000000009','IT','Engineer',34500,'2018-01-10','Hyde
rabad'),
(10,'Emp10','LN10','emp10@company.com','9000000010','HR','Analyst',35000,'2018-01-11',
'Bangalore'),
(11,'Emp11','LN11','emp11@company.com','9000000011','Finance','Manager',35500,'2018-01-12',
'Chennai'),
(12,'Emp12','LN12','emp12@company.com','9000000012','Sales','Lead',36000,'2018-01-13','
Pune'),
(13,'Emp13','LN13','emp13@company.com','9000000013','IT','Engineer',36500,'2018-01-14','
Hyderabad'),
(14,'Emp14','LN14','emp14@company.com','9000000014','HR','Analyst',37000,'2018-01-15','
Bangalore'),
(15,'Emp15','LN15','emp15@company.com','9000000015','Finance','Manager',37500,'2018-01-16',
'Chennai'),
(16,'Emp16','LN16','emp16@company.com','9000000016','Sales','Lead',38000,'2018-01-17','
Pune'),
(17,'Emp17','LN17','emp17@company.com','9000000017','IT','Engineer',38500,'2018-01-18','
Hyderabad'),
(18,'Emp18','LN18','emp18@company.com','9000000018','HR','Analyst',39000,'2018-01-19','
Bangalore'),
(19,'Emp19','LN19','emp19@company.com','9000000019','Finance','Manager',39500,'2018-01-20',
'Chennai'),
(20,'Emp20','LN20','emp20@company.com','9000000020','Sales','Lead',40000,'2018-01-21','
Pune'),
(21,'Emp21','LN21','emp21@company.com','9000000021','IT','Engineer',40500,'2018-01-22','
Hyderabad'),
(22,'Emp22','LN22','emp22@company.com','9000000022','HR','Analyst',41000,'2018-01-23','
Bangalore'),
(23,'Emp23','LN23','emp23@company.com','9000000023','Finance','Manager',41500,'2018-01-24',
'Chennai'),
(24,'Emp24','LN24','emp24@company.com','9000000024','Sales','Lead',42000,'2018-01-25','
Pune'),
(25,'Emp25','LN25','emp25@company.com','9000000025','IT','Engineer',42500,'2018-01-26','
Hyderabad'),
(26,'Emp26','LN26','emp26@company.com','9000000026','HR','Analyst',43000,'2018-01-27','
Bangalore'),
(27,'Emp27','LN27','emp27@company.com','9000000027','Finance','Manager',43500,'2018-01-28',
'Chennai'),
(28,'Emp28','LN28','emp28@company.com','9000000028','Sales','Lead',44000,'2018-01-29','
Pune'),
(29,'Emp29','LN29','emp29@company.com','9000000029','IT','Engineer',44500,'2018-01-30','
Hyderabad'),
(30,'Emp30','LN30','emp30@company.com','9000000030','HR','Analyst',45000,'2018-01-31','
Bangalore'),
(31,'Emp31','LN31','emp31@company.com','9000000031','Finance','Manager',45500,'2018-02-01',
'Chennai'),
(32,'Emp32','LN32','emp32@company.com','9000000032','Sales','Lead',46000,'2018-02-02','
Pune'),
(33,'Emp33','LN33','emp33@company.com','9000000033','IT','Engineer',46500,'2018-02-03','
Hyderabad'),
(34,'Emp34','LN34','emp34@company.com','9000000034','HR','Analyst',47000,'2018-02-04','
Bangalore'),
(35,'Emp35','LN35','emp35@company.com','9000000035','Finance','Manager',47500,'2018-02-05',
'Chennai'),
(36,'Emp36','LN36','emp36@company.com','9000000036','Sales','Lead',48000,'2018-02-06','
Pune'),
(37,'Emp37','LN37','emp37@company.com','9000000037','IT','Engineer',48500,'2018-02-07','
Hyderabad'),
(38,'Emp38','LN38','emp38@company.com','9000000038','HR','Analyst',49000,'2018-02-08','
Bangalore'),
(39,'Emp39','LN39','emp39@company.com','9000000039','Finance','Manager',49500,'2018-02-09',
'Chennai'),
(40,'Emp40','LN40','emp40@company.com','9000000040','Sales','Lead',50000,'2018-02-10','
Pune'),
(41,'Emp41','LN41','emp41@company.com','9000000041','IT','Engineer',50500,'2018-02-11','
Hyderabad'),
(42,'Emp42','LN42','emp42@company.com','9000000042','HR','Analyst',51000,'2018-02-12','
Bangalore'),
(43,'Emp43','LN43','emp43@company.com','9000000043','Finance','Manager',51500,'2018-02-13',
'Chennai'),
(44,'Emp44','LN44','emp44@company.com','9000000044','Sales','Lead',52000,'2018-02-14','
Pune'),
(45,'Emp45','LN45','emp45@company.com','9000000045','IT','Engineer',52500,'2018-02-15','
Hyderabad'),
(46,'Emp46','LN46','emp46@company.com','9000000046','HR','Analyst',53000,'2018-02-16','
Bangalore'),
(47,'Emp47','LN47','emp47@company.com','9000000047','Finance','Manager',53500,'2018-02-17',
'Chennai'),
(48,'Emp48','LN48','emp48@company.com','9000000048','Sales','Lead',54000,'2018-02-18','
Pune'),
(49,'Emp49','LN49','emp49@company.com','9000000049','IT','Engineer',54500,'2018-02-19','
Hyderabad'),
(50,'Emp50','LN50','emp50@company.com','9000000050','HR','Analyst',55000,'2018-02-20','
Bangalore');
-- Products (50 )
INSERT INTO Products VALUES
(1,'Product1','Electronics','Brand1',100,150,60,'Supplier1','2020-01-02','Active'),
(2,'Product2','Clothing','Brand2',110,165,61,'Supplier2','2020-01-03','Active'),
(3,'Product3','Grocery','Brand3',120,180,62,'Supplier3','2020-01-04','Inactive'),
(4,'Product4','Furniture','Brand4',130,195,63,'Supplier4','2020-01-05','Active'),
(5,'Product5','Electronics','Brand5',140,210,64,'Supplier5','2020-01-06','Active'),
(6,'Product6','Clothing','Brand6',150,225,65,'Supplier1','2020-01-07','Inactive'),
(7,'Product7','Grocery','Brand7',160,240,66,'Supplier2','2020-01-08','Active'),
(8,'Product8','Furniture','Brand8',170,255,67,'Supplier3','2020-01-09','Active'),
(9,'Product9','Electronics','Brand9',180,270,68,'Supplier4','2020-01-10','Inactive'),
(10,'Product10','Clothing','Brand10',190,285,69,'Supplier5','2020-01-11','Active'),
(11,'Product11','Grocery','Brand1',200,300,70,'Supplier1','2020-01-12','Active'),
(12,'Product12','Furniture','Brand2',210,315,71,'Supplier2','2020-01-13','Inactive'),
(13,'Product13','Electronics','Brand3',220,330,72,'Supplier3','2020-01-14','Active'),
(14,'Product14','Clothing','Brand4',230,345,73,'Supplier4','2020-01-15','Active'),
(15,'Product15','Grocery','Brand5',240,360,74,'Supplier5','2020-01-16','Inactive'),
(16,'Product16','Furniture','Brand6',250,375,75,'Supplier1','2020-01-17','Active'),
(17,'Product17','Electronics','Brand7',260,390,76,'Supplier2','2020-01-18','Active'),
(18,'Product18','Clothing','Brand8',270,405,77,'Supplier3','2020-01-19','Inactive'),
(19,'Product19','Grocery','Brand9',280,420,78,'Supplier4','2020-01-20','Active'),
(20,'Product20','Furniture','Brand10',290,435,79,'Supplier5','2020-01-21','Active'),
(21,'Product21','Electronics','Brand1',300,450,80,'Supplier1','2020-01-22','Inactive'),
(22,'Product22','Clothing','Brand2',310,465,81,'Supplier2','2020-01-23','Active'),
(23,'Product23','Grocery','Brand3',320,480,82,'Supplier3','2020-01-24','Active'),
(24,'Product24','Furniture','Brand4',330,495,83,'Supplier4','2020-01-25','Inactive'),
(25,'Product25','Electronics','Brand5',340,510,84,'Supplier5','2020-01-26','Active'),
(26,'Product26','Clothing','Brand6',350,525,85,'Supplier1','2020-01-27','Active'),
(27,'Product27','Grocery','Brand7',360,540,86,'Supplier2','2020-01-28','Inactive'),
(28,'Product28','Furniture','Brand8',370,555,87,'Supplier3','2020-01-29','Active'),
(29,'Product29','Electronics','Brand9',380,570,88,'Supplier4','2020-01-30','Active'),
(30,'Product30','Clothing','Brand10',390,585,89,'Supplier5','2020-01-31','Inactive'),
(31,'Product31','Grocery','Brand1',400,600,90,'Supplier1','2020-02-01','Active'),
(32,'Product32','Furniture','Brand2',410,615,91,'Supplier2','2020-02-02','Active'),
(33,'Product33','Electronics','Brand3',420,630,92,'Supplier3','2020-02-03','Inactive'),
(34,'Product34','Clothing','Brand4',430,645,93,'Supplier4','2020-02-04','Active'),
(35,'Product35','Grocery','Brand5',440,660,94,'Supplier5','2020-02-05','Active'),
(36,'Product36','Furniture','Brand6',450,675,95,'Supplier1','2020-02-06','Inactive'),
(37,'Product37','Electronics','Brand7',460,690,96,'Supplier2','2020-02-07','Active'),
(38,'Product38','Clothing','Brand8',470,705,97,'Supplier3','2020-02-08','Active'),
(39,'Product39','Grocery','Brand9',480,720,98,'Supplier4','2020-02-09','Inactive'),
(40,'Product40','Furniture','Brand10',490,735,99,'Supplier5','2020-02-10','Active'),
(41,'Product41','Electronics','Brand1',500,750,100,'Supplier1','2020-02-11','Active'),
(42,'Product42','Clothing','Brand2',510,765,101,'Supplier2','2020-02-12','Inactive'),
(43,'Product43','Grocery','Brand3',520,780,102,'Supplier3','2020-02-13','Active'),
(44,'Product44','Furniture','Brand4',530,795,103,'Supplier4','2020-02-14','Active'),
(45,'Product45','Electronics','Brand5',540,810,104,'Supplier5','2020-02-15','Inactive'),
(46,'Product46','Clothing','Brand6',550,825,105,'Supplier1','2020-02-16','Active'),
(47,'Product47','Grocery','Brand7',560,840,106,'Supplier2','2020-02-17','Active'),
(48,'Product48','Furniture','Brand8',570,855,107,'Supplier3','2020-02-18','Inactive'),
(49,'Product49','Electronics','Brand9',580,870,108,'Supplier4','2020-02-19','Active'),
(50,'Product50','Clothing','Brand10',590,885,109,'Supplier5','2020-02-20','Active');
-- Orders (50 rows)
-- =========================
INSERT INTO Orders VALUES
(1,'2022-01-01','Cust1','cust1@mail.com','8000000001',1,1,150,'Delivered','UPI'),
(2,'2022-01-02','Cust2','cust2@mail.com','8000000002',2,2,330,'Shipped','Card'),
(3,'2022-01-03','Cust3','cust3@mail.com','8000000003',3,3,540,'Delivered','NetBanking'),
(4,'2022-01-04','Cust4','cust4@mail.com','8000000004',4,1,195,'Placed','Cash'),
(5,'2022-01-05','Cust5','cust5@mail.com','8000000005',5,2,420,'Delivered','UPI'),
(6,'2022-01-06','Cust6','cust6@mail.com','8000000006',6,3,675,'Shipped','Card'),
(7,'2022-01-07','Cust7','cust7@mail.com','8000000007',7,1,240,'Delivered','NetBanking'),
(8,'2022-01-08','Cust8','cust8@mail.com','8000000008',8,2,510,'Placed','Cash'),
(9,'2022-01-09','Cust9','cust9@mail.com','8000000009',9,3,810,'Delivered','UPI'),
(10,'2022-01-10','Cust10','cust10@mail.com','8000000010',10,1,285,'Shipped','Card'),
(11,'2022-01-11','Cust11','cust11@mail.com','8000000011',11,2,600,'Delivered','NetBanking'),
(12,'2022-01-12','Cust12','cust12@mail.com','8000000012',12,3,945,'Placed','Cash'),
(13,'2022-01-13','Cust13','cust13@mail.com','8000000013',13,1,330,'Delivered','UPI'),
(14,'2022-01-14','Cust14','cust14@mail.com','8000000014',14,2,690,'Shipped','Card'),
(15,'2022-01-15','Cust15','cust15@mail.com','8000000015',15,3,1080,'Delivered','NetBanking'),
(16,'2022-01-16','Cust16','cust16@mail.com','8000000016',16,1,375,'Placed','Cash'),
(17,'2022-01-17','Cust17','cust17@mail.com','8000000017',17,2,780,'Delivered','UPI'),
(18,'2022-01-18','Cust18','cust18@mail.com','8000000018',18,3,1215,'Shipped','Card'),
(19,'2022-01-19','Cust19','cust19@mail.com','8000000019',19,1,420,'Delivered','NetBanking'
),
(20,'2022-01-20','Cust20','cust20@mail.com','8000000020',20,2,870,'Placed','Cash'),
(21,'2022-01-21','Cust21','cust21@mail.com','8000000021',21,3,1350,'Delivered','UPI'),
(22,'2022-01-22','Cust22','cust22@mail.com','8000000022',22,1,465,'Shipped','Card'),
(23,'2022-01-23','Cust23','cust23@mail.com','8000000023',23,2,960,'Delivered','NetBanking'
),
(24,'2022-01-24','Cust24','cust24@mail.com','8000000024',24,3,1485,'Placed','Cash'),
(25,'2022-01-25','Cust25','cust25@mail.com','8000000025',25,1,510,'Delivered','UPI'),
(26,'2022-01-26','Cust26','cust26@mail.com','8000000026',26,2,1050,'Shipped','Card'),
(27,'2022-01-27','Cust27','cust27@mail.com','8000000027',27,3,1620,'Delivered','NetBankin
g'),
(28,'2022-01-28','Cust28','cust28@mail.com','8000000028',28,1,555,'Placed','Cash'),
(29,'2022-01-29','Cust29','cust29@mail.com','8000000029',29,2,1140,'Delivered','UPI'),
(30,'2022-01-30','Cust30','cust30@mail.com','8000000030',30,3,1755,'Shipped','Card'),
(31,'2022-01-31','Cust31','cust31@mail.com','8000000031',31,1,600,'Delivered','NetBanking'
),
(32,'2022-02-01','Cust32','cust32@mail.com','8000000032',32,2,1230,'Placed','Cash'),
(33,'2022-02-02','Cust33','cust33@mail.com','8000000033',33,3,1890,'Delivered','UPI'),
(34,'2022-02-03','Cust34','cust34@mail.com','8000000034',34,1,645,'Shipped','Card'),
(35,'2022-02-04','Cust35','cust35@mail.com','8000000035',35,2,1320,'Delivered','NetBankin
g'),
(36,'2022-02-05','Cust36','cust36@mail.com','8000000036',36,3,2025,'Placed','Cash'),
(37,'2022-02-06','Cust37','cust37@mail.com','8000000037',37,1,690,'Delivered','UPI'),
(38,'2022-02-07','Cust38','cust38@mail.com','8000000038',38,2,1410,'Shipped','Card'),
(39,'2022-02-08','Cust39','cust39@mail.com','8000000039',39,3,2160,'Delivered','NetBankin
g'),
(40,'2022-02-09','Cust40','cust40@mail.com','8000000040',40,1,735,'Placed','Cash'),
(41,'2022-02-10','Cust41','cust41@mail.com','8000000041',41,2,1500,'Delivered','UPI'),
(42,'2022-02-11','Cust42','cust42@mail.com','8000000042',42,3,2295,'Shipped','Card'),
(43,'2022-02-12','Cust43','cust43@mail.com','8000000043',43,1,780,'Delivered','NetBanking'
),
(44,'2022-02-13','Cust44','cust44@mail.com','8000000044',44,2,1590,'Placed','Cash'),
(45,'2022-02-14','Cust45','cust45@mail.com','8000000045',45,3,2430,'Delivered','UPI'),
(46,'2022-02-15','Cust46','cust46@mail.com','8000000046',46,1,825,'Shipped','Card'),
(47,'2022-02-16','Cust47','cust47@mail.com','8000000047',47,2,1680,'Delivered','NetBankin
g'),
(48,'2022-02-17','Cust48','cust48@mail.com','8000000048',48,3,2565,'Placed','Cash'),
(49,'2022-02-18','Cust49','cust49@mail.com','8000000049',49,1,870,'Delivered','UPI'),
(50,'2022-02-19','Cust50','cust50@mail.com','8000000050',50,2,1770,'Shipped','Card');
-- Sales (50 rows)
-- =========================
INSERT INTO Sales VALUES
(1,1,1,'2022-01-01',1,150,150,5,45,'South'),
(2,2,2,'2022-01-02',2,165,330,10,60,'North'),
(3,3,3,'2022-01-03',3,180,540,15,90,'East'),
(4,4,4,'2022-01-04',1,195,195,5,65,'West'),
(5,5,5,'2022-01-05',2,210,420,10,80,'South'),
(6,6,6,'2022-01-06',3,225,675,15,120,'North'),
(7,7,7,'2022-01-07',1,240,240,5,80,'East'),
(8,8,8,'2022-01-08',2,255,510,10,100,'West'),
(9,9,9,'2022-01-09',3,270,810,15,150,'South'),
(10,10,10,'2022-01-10',1,285,285,5,95,'North'),
(11,11,11,'2022-01-11',2,300,600,10,200,'East'),
(12,12,12,'2022-01-12',3,315,945,15,250,'West'),
(13,13,13,'2022-01-13',1,330,330,5,110,'South'),
(14,14,14,'2022-01-14',2,345,690,10,180,'North'),
(15,15,15,'2022-01-15',3,360,1080,15,300,'East'),
(16,16,16,'2022-01-16',1,375,375,5,125,'West'),
(17,17,17,'2022-01-17',2,390,780,10,200,'South'),
(18,18,18,'2022-01-18',3,405,1215,15,350,'North'),
(19,19,19,'2022-01-19',1,420,420,5,140,'East'),
(20,20,20,'2022-01-20',2,435,870,10,230,'West'),
(21,21,21,'2022-01-21',3,450,1350,15,400,'South'),
(22,22,22,'2022-01-22',1,465,465,5,155,'North'),
(23,23,23,'2022-01-23',2,480,960,10,260,'East'),
(24,24,24,'2022-01-24',3,495,1485,15,450,'West'),
(25,25,25,'2022-01-25',1,510,510,5,170,'South'),
(26,26,26,'2022-01-26',2,525,1050,10,280,'North'),
(27,27,27,'2022-01-27',3,540,1620,15,500,'East'),
(28,28,28,'2022-01-28',1,555,555,5,185,'West'),
(29,29,29,'2022-01-29',2,570,1140,10,300,'South'),
(30,30,30,'2022-01-30',3,585,1755,15,550,'North'),
(31,31,31,'2022-01-31',1,600,600,5,200,'East'),
(32,32,32,'2022-02-01',2,615,1230,10,330,'West'),
(33,33,33,'2022-02-02',3,630,1890,15,600,'South'),
(34,34,34,'2022-02-03',1,645,645,5,215,'North'),
(35,35,35,'2022-02-04',2,660,1320,10,350,'East'),
(36,36,36,'2022-02-05',3,675,2025,15,650,'West'),
(37,37,37,'2022-02-06',1,690,690,5,230,'South'),
(38,38,38,'2022-02-07',2,705,1410,10,370,'North'),
(39,39,39,'2022-02-08',3,720,2160,15,700,'East'),
(40,40,40,'2022-02-09',1,735,735,5,245,'West'),
(41,41,41,'2022-02-10',2,750,1500,10,400,'South'),
(42,42,42,'2022-02-11',3,765,2295,15,750,'North'),
(43,43,43,'2022-02-12',1,780,780,5,260,'East'),
(44,44,44,'2022-02-13',2,795,1590,10,420,'West'),
(45,45,45,'2022-02-14',3,810,2430,15,800,'South'),
(46,46,46,'2022-02-15',1,825,825,5,275,'North'),
(47,47,47,'2022-02-16',2,840,1680,10,450,'East'),
(48,48,48,'2022-02-17',3,855,2565,15,850,'West'),
(49,49,49,'2022-02-18',1,870,870,5,290,'South'),
(50,50,50,'2022-02-19',2,885,1770,10,480,'North');
-- Employee_Project (50 rows)
INSERT INTO Employee_Project VALUES
(1,1,1,'Project1','Developer',50,'2021-01-01','2021-06-01','Completed',NOW()),
(2,2,2,'Project2','Tester',60,'2021-01-05','2021-07-01','Active',NOW()),
(3,3,3,'Project3','Lead',70,'2021-01-10','2021-08-01','Completed',NOW()),
(4,4,4,'Project4','Manager',80,'2021-01-15','2021-09-01','Active',NOW()),
(5,5,5,'Project5','Developer',90,'2021-01-20','2021-10-01','On Hold',NOW()),
(6,6,6,'Project6','Tester',50,'2021-01-25','2021-06-15','Completed',NOW()),
(7,7,7,'Project7','Lead',60,'2021-02-01','2021-07-15','Active',NOW()),
(8,8,8,'Project8','Manager',70,'2021-02-05','2021-08-15','Completed',NOW()),
(9,9,9,'Project9','Developer',80,'2021-02-10','2021-09-15','Active',NOW()),
(10,10,10,'Project10','Tester',90,'2021-02-15','2021-10-15','On Hold',NOW()),
(11,11,11,'Project11','Lead',50,'2021-02-20','2021-06-20','Completed',NOW()),
(12,12,12,'Project12','Manager',60,'2021-02-25','2021-07-20','Active',NOW()),
(13,13,13,'Project13','Developer',70,'2021-03-01','2021-08-20','Completed',NOW()),
(14,14,14,'Project14','Tester',80,'2021-03-05','2021-09-20','Active',NOW()),
(15,15,15,'Project15','Lead',90,'2021-03-10','2021-10-20','On Hold',NOW()),
(16,16,16,'Project16','Manager',50,'2021-03-15','2021-06-30','Completed',NOW()),
(17,17,17,'Project17','Developer',60,'2021-03-20','2021-07-30','Active',NOW()),
(18,18,18,'Project18','Tester',70,'2021-03-25','2021-08-30','Completed',NOW()),
(19,19,19,'Project19','Lead',80,'2021-04-01','2021-09-30','Active',NOW()),
(20,20,20,'Project20','Manager',90,'2021-04-05','2021-10-30','On Hold',NOW()),
(21,21,1,'Project1','Developer',50,'2021-04-10','2021-06-01','Completed',NOW()),
(22,22,2,'Project2','Tester',60,'2021-04-15','2021-07-01','Active',NOW()),
(23,23,3,'Project3','Lead',70,'2021-04-20','2021-08-01','Completed',NOW()),
(24,24,4,'Project4','Manager',80,'2021-04-25','2021-09-01','Active',NOW()),
(25,25,5,'Project5','Developer',90,'2021-05-01','2021-10-01','On Hold',NOW()),
(26,26,6,'Project6','Tester',50,'2021-05-05','2021-06-15','Completed',NOW()),
(27,27,7,'Project7','Lead',60,'2021-05-10','2021-07-15','Active',NOW()),
(28,28,8,'Project8','Manager',70,'2021-05-15','2021-08-15','Completed',NOW()),
(29,29,9,'Project9','Developer',80,'2021-05-20','2021-09-15','Active',NOW()),
(30,30,10,'Project10','Tester',90,'2021-05-25','2021-10-15','On Hold',NOW()),
(31,31,11,'Project11','Lead',50,'2021-06-01','2021-06-20','Completed',NOW()),
(32,32,12,'Project12','Manager',60,'2021-06-05','2021-07-20','Active',NOW()),
(33,33,13,'Project13','Developer',70,'2021-06-10','2021-08-20','Completed',NOW()),
(34,34,14,'Project14','Tester',80,'2021-06-15','2021-09-20','Active',NOW()),
(35,35,15,'Project15','Lead',90,'2021-06-20','2021-10-20','On Hold',NOW()),
(36,36,16,'Project16','Manager',50,'2021-06-25','2021-06-30','Completed',NOW()),
(37,37,17,'Project17','Developer',60,'2021-07-01','2021-07-30','Active',NOW()),
(38,38,18,'Project18','Tester',70,'2021-07-05','2021-08-30','Completed',NOW()),
(39,39,19,'Project19','Lead',80,'2021-07-10','2021-09-30','Active',NOW()),
(40,40,20,'Project20','Manager',90,'2021-07-15','2021-10-30','On Hold',NOW()),
(41,41,1,'Project1','Developer',50,'2021-07-20','2021-06-01','Completed',NOW()),
(42,42,2,'Project2','Tester',60,'2021-07-25','2021-07-01','Active',NOW()),
(43,43,3,'Project3','Lead',70,'2021-08-01','2021-08-01','Completed',NOW()),
(44,44,4,'Project4','Manager',80,'2021-08-05','2021-09-01','Active',NOW()),
(45,45,5,'Project5','Developer',90,'2021-08-10','2021-10-01','On Hold',NOW()),
(46,46,6,'Project6','Tester',50,'2021-08-15','2021-06-15','Completed',NOW()),
(47,47,7,'Project7','Lead',60,'2021-08-20','2021-07-15','Active',NOW()),
(48,48,8,'Project8','Manager',70,'2021-08-25','2021-08-15','Completed',NOW()),
(49,49,9,'Project9','Developer',80,'2021-09-01','2021-09-15','Active',NOW()),
(50,50,10,'Project10','Tester',90,'2021-09-05','2021-10-15','On Hold',NOW());

