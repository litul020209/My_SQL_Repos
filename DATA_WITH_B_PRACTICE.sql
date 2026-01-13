use mydatabase;
use salesdb;
/* ---------------------------JOIN SESSION--------------------------- */
/* inner join */
-- select 
--       col 1
--       col 2
-- from A
-- inner join 
-- B
-- on A.col1=B.col1;

/* left join */
-- select 
--       col 1
--       col 2
-- from A
-- left join 
-- B
-- on A.col1=B.col1;

/* right join */
-- select 
--       col1,
--       col2
-- from A
-- left join
-- B 
-- on
-- col1=col2;
/* full join */
-- select 
--       col1,
--       col2
-- from A
-- full join
-- B 
-- on
-- col1=col2;

/* left join excluding inner join */
-- select
--       col1,
--       col2
-- from A as a
-- left join 
-- B as b
-- on a.col1=b.col1
-- where a.col1 is not null;

/* right join excluding inner join */
-- select
--       col1,
--       col2
-- from A as a
-- right join 
-- B as b
-- on a.col1=b.col1
-- where b.col1 is not null;

/* full join excluding inner join */
-- select
--       col1,
--       col2
-- from A as a
-- full join 
-- B as b
-- on a.col1=b.col1
-- where b.col1 is not null or a.col1 is not null;



-- USING SALESDB RETRIVE SPECIFIC COLUMN 
-- FOR EACH ORDER DISPLAY
-- ORDER ID
-- CUSTOMERS NAME
-- PRODUCT NAME
-- SALES AMOUNT NAME
-- PRODUCT PRICE
-- SALES PERSON NAME



select * from customers;
select * from employees;
select * from orders;
select * from orders_archive;
select * from products;

-- this is the final query
select 
       o.orderid,
	   o.sales,
       c.firstname,
       c.lastname,
       p.product as productname,
       p.price,
       e.firstname as employee_first_name,
       e.lastname as employee_last_name
from orders as o
left join customers as c
on o.customerid=c.customerid
left join products as p
on o.productid=p.productid
left join employees as e
on o.salespersonid=e.employeeid;
/* JOIN SESSION END */








/* ---------------------------SET OPERATORS------------------------- */
/* UNION */
-- combine the data from employess and customers.
select * from employees;
select * from customers;

select 
       firstname ,
       lastname
from employees
union
select 
       firstname ,
       lastname
from customers ;

/* UNION ALL */
-- combine the data from employess and customers including duplicate.
select * from employees;
select * from customers;

select 
       firstname ,
       lastname
from employees
union all
select 
       firstname ,
       lastname
from customers ;

/* EXCEPT [SQL SERVER]-WHERE NOT EXISTS [MYSQL] */
-- find the customers who are not employee at the same time
select
      firstname,
      lastname
from customers as c
where not exists (
    select firstname,
           lastname
    from employees as e
    where c.firstname = e.firstname
      and c.lastname = e.lastname
);


-- IN SQLSEVER
-- select 
--      firstname,
--      lastname
-- from customers
-- except 
-- select 
--      firstname,
--      lastname
-- from employees

/* WHERE EXISTS[MYSQL] - INTERSECT[SQLSERVER] */
-- find the customers who are  employee at the same time
select
      firstname,
      lastname
from customers as c
where  exists (
    select firstname,
           lastname
    from employees as e
    where c.firstname = e.firstname
      and c.lastname = e.lastname
);

-- IN SQLSEVER
-- select 
--      firstname,
--      lastname
-- from customers
-- intersect
-- select 
--      firstname,
--      lastname
-- from employees

/* example of set use caese */
-- orders are store in separate table [orders,orders_archive] combine all orders with out duplicate.
select * from orders;
select * from orders_archive;

select *
from orders
union 
select *
from orders_archive;

/* SET SESSION END */





/* --------------------------------WINDOWS FUNCTION-------------------------------- */
-- find total sales across all orders

select
     sum(sales) as totalsales
from orders;
	
-- find the total sales for each product
select
	 productid,
     orderid,
     orderdate,
	 sum(sales) as totalsales
from orders
group by productid;

-- find the total sales for each product additionaly provide details such as orderid and orderdate.

-- using group by (but this is not a efficient aggregate method).
select
	 productid,
     orderid,
     orderdate,
	 sum(sales) as totalsales
from orders
group by 
        orderid,
        orderdate,
        productid;
        
-- using window function
select
	 productid,
     orderid,
     orderdate,
	 sum(sales) over(partition by productid) totalsales
from orders;

-- partition by clause --
-- find the total sales across all order additional details such as order id and order date.
select
     orderid,
     orderdate,
     productid,
     sum(sales) over() as totalsales
from orders;
	
-- find the total sales across each product additional details such as order id and order date.
select
     orderid,
     orderdate,
     productid,
     sum(sales) over(partition by productid) as totalsales
from orders;

-- find the total sales across each product and total sales across all product
-- additional details such as order id and order date.
select
     orderid,
     orderdate,
     productid,
     sum(sales) over(partition by productid) as totalsales,
     sum(sales) over() as finalsales
from orders;

-- find the total sales for all comibination of product and order status.
select
     orderid,
     orderdate,
     productid,
     orderstatus,
     sum(sales) over(partition by productid,orderstatus) as totalsales,
     sum(sales) over() as finalsales
from orders;

-- order by clause --
-- rank each order based on their sales from highest to lowest 
-- additional provide details such as order id and orderdates.
select 
      orderid,
      orderdate,
      sales,
      rank() over(order by sales desc) as "rank"
from orders;

-- frame clause --
select 
      orderid,
      orderdate,
      orderstatus,
      sales,
      sum(sales) over(partition by orderstatus order by orderdate asc, orderid desc
                      rows between unbounded preceding and unbounded following) as totalsales
from orders;


-- rank on customers based on their total sales
select 
      customerid,
      sum(sales) as totalsales,
      rank() over(order by sum(sales) desc) as "rank"
from orders
group by customerid;

/* aggregate function */

-- count()
-- find the total number of orders for each product
select
      productid,
      count(productid) over(partition by productid)
from orders;
      
-- find the total number of orders
select 
      count(1) as totalorders
from orders;

-- find the total number of orders with orderid and orderdate
select
      orderid,
      orderdate,
      count(1) over() as totalorders
from orders;

-- find the total number of orders from each customer
select 
      customerid,
      orderid,
      count(*) over(partition by customerid) as totalorders
from orders;
      
-- find the total number of customers and additionally provide all customer's details
select 
       customerid,
       firstname,
       lastname,
       country,
       score,
       count(*) over() as totalcustomers
from customers;

-- find the totalnumber of scores for customers
select 
       *,
       count(*) over() as totalcustomers,
       count(score) over() as totalscores
from customers;

-- check the orderarchive contain any duplicate rows
select
      orderid,
      count(1) over(partition by orderid) no_of_orderid
from orders_archive;

-- sum()
-- find the total sales across all orders
-- and the total sales across each product
-- additional provide details such as orderid and orderdate.
select 
      orderid,
      orderdate,
      productid,
      sum(sales) over(partition by productid) as productsales,
      sum(sales) over() as totalsales 
from orders;

-- find the percentage contribution of each product sales to the totalsales.
select
      productid,
      sales,
      sum(sales) over(partition by productid) as productsales,
      cast(sum(sales) over (partition by productid) * 100.0/sum(sales) over ()as decimal(10,2)) as percentage,
      sum(sales) over() totalsales
from orders;

-- avg()
-- find the avg sales for each product
select
      *,
	  avg(sales) over() as avgsales
from orders;

-- find the avg salaes across all orders
-- and the avg sales for each product
-- additional details such as orderid,orderdate
select
      orderid,
      orderdate,
      productid,
	  avg(coalesce(sales,0)) over(partition by productid) as product_avg,
      avg(coalesce(sales,0)) over() as total_order_avg
from orders;

-- find avg scores of customers
-- additional provide details such as customerid , lastname
select
      customerid,
      lastname,
      score,
      avg(coalesce(score,0)) over() as avgscorer
from customers;

-- find all orders where sales is higher than avg sales across all orders.
select
      *
from(
	select
		  orderid,
		  sales,
		  avg(sales) over() avgsales
	from orders
    )t where sales > avgsales;
     
-- min() and max()
-- find the lowest and highest across all orders
-- find the lowest sales and highest sales for each product
-- additional details such as orderid,orderdate
select
     orderid,
     orderdate,
     productid,
     min(coalesce(sales,0)) over(partition by productid) as product_lowestsales,
     max(coalesce(sales,0)) over(partition by productid) as product_highestsales,
     min(coalesce(sales,0)) over() as lowest_total_sales,
     max(coalesce(sales,0)) over() as highest_total_sales
from orders;

-- show the employee who have highest salary
select
      *
from(
select
      *,
      max(salary) over() as highestsalary
from employees
    )t where salary = highestsalary;
-- or
select
      *
from employees
where salary = ( select max(salary) from employees );
                 
-- running total
-- calculate moving avg of sales for each product over time .
select 
     orderid,
     productid,
     sales,
     avg(sales) over(partition by productid order by productid 
					rows between unbounded preceding and current row) as runningtotal
from orders;

-- rooling totla
-- calculate moving avg of sales for each product over time, including next order.
select 
     orderid,
     productid,
     sales,
     avg(sales) over(partition by productid order by productid 
					rows between current row and 1 following) as roolingtotal
from orders;


/* Rank Function */

-- rank the orders based on their sales form highest to lowest.
select 
      row_number() over(order by sales desc) as "row_num",
      orderid,
      sales,
      productid
from orders;

-- rank the orders based on their sales form highest to lowest.
select 
      rank() over(order by sales desc) as "rank",
      orderid,
      sales,
      productid
from orders;

-- rank the orders based on their sales form highest to lowest.
select 
      dense_rank() over(order by sales desc) as "dense_rank",
      orderid,
      sales,
      productid
from orders;

-- find top highest sales for each product.
select 
     *
from(
select
	  productid,
      sales,
      row_number() over(partition by productid order by sales desc) as "highestsales"
from orders
)t where highestsales=1;

-- find the lowest two customers based on their total sales.
select
      *
from(
select 
      customerid,      
      sum(sales) as totalsales,
      row_number() over(order by sum(sales) asc ) r
from orders
group by customerid
)t where r =1 or r=2;


select
     *
from(
SELECT
    customerid,
    sales,
    totalsales,
    dense_rank() over (ORDER BY totalsales) AS rn
FROM (
    SELECT
        customerid,
        sales,
        SUM(sales) OVER (PARTITION BY customerid) AS totalsales
    FROM orders
) t
ORDER BY totalsales
)t where rn <=2;

-- assign unique id to  rows of  table of order_archive.
SELECT
    ROW_NUMBER() OVER (ORDER BY orderid,orderdate) AS uniqueID,
    t.*
FROM orders_archive t;


-- identify the duplicate rows in order archive
-- and return a clean rersult with out any duplicate.
select
*
from(
select 
      row_number() over(partition by orderid order by creationtime desc) as rownum,
      t.*
from orders_archive t
)t where rownum =1;

-- ntile()
select
      orderid,
      sales,
      ntile(3) over(order by orderid) as nt
from orders;


-- segment all orders into 3 catagories
-- high,medium,lowsales
select
*,
case
    when nt=1 then 'high'
    when nt=2 then 'medium'
    when nt=3 then 'low'
end salessegment
from(
select
       orderid,
       sales,
       ntile(3) over(order by sales desc) nt
from orders
)t ;

-- find the product that fall within the 
-- highest 40% of prices.
select
*
from(
select
	productid,
	product,
	price,
	cume_dist() over(order by price ) as percentage
from products
)t where percentage > 0.4;

/* value function */

-- analyze month over month performance by finding the 
-- percentage change in sales between current and preveous month.
-- lead()/lag()
select
     *     
from(
select
     orderid,
     orderdate,
     sales,
     month(orderdate) as By_month,
     sum(sales) over(partition by By_month) as totalsales,
     row_number() over(partition by By_month order by By_month asc) as rank_num
from orders
)t where rank_num=1;

-- first_value() / last_value()
-- find the lowest and highest sales for each product.
select
      o.productid,
      p.product
from orders o
left join products p
on o.productid=p.productid;

/* ------------------------End Session------------------------- */



/* -----------------------String Function-----------------------*/

-- concat()
-- conacate firstname and country into one column.
select
      first_name,
      country,
      concat(first_name,country) as 'firstname_country'
from customers;

-- concat_ws()
-- conacate_wise firstname and country into one column.
select
      first_name,
      country,
      concat_ws("-",first_name,country) as 'firstname_country' 
from customers;

-- lower()/upper()
-- covert all first_name to lower case and upper case
select
      first_name,
      lower(first_name) as lowerfirstname,
      upper(first_name) as upperfirstname
from customers;

-- trim()/ltrim()/rtrim()
-- find customers whos firstname contain leading or traling space
select
	  *
from customers
where  first_name != trim(first_name) ;

-- or using
-- length()/character_length()
select
	  *
from customers
where  length(first_name) != length(trim(first_name)) ;

-- replace()
-- remove dashes froma phone number

select
      replace("9867-2345-90","-","") phone_number;

-- left()/right()
-- retrive first two and last two character from each first_name
select
      left(trim(first_name),2) as "first2c",
      right(trim(first_name),2) as "last2c"
from customers;

-- substring()/substr()
-- retrive a list of all customers first_name after removing first character.
select
      first_name,
      substring(trim(first_name),2,length(trim(first_name))) as firstname
from customers;

-- instr()
-- check in which first_name space is present
select
	  first_name,
      instr(first_name," ") as checking
from customers;

-- reverse()
-- reverse the first_name
select
      first_name,
	  reverse(first_name) as reverseName
from customers;

-- insert()
select insert("hello world",2,4,"hello");

-- find_in_set()
select find_in_set("a","a,b,c,d,e,f");

select find_in_set("c","a,b,c,d,e,f"); 

select find_in_set("f","a,b,c,d,e,f");

select find_in_set("abc","a,b,c,d,e,f");

/*------------------- End Session ----------------*/


/* --------------------------------------Number Function----------------------------------------*/

select ceil(1.23) as ceil;

select floor(1.23) as floor; 

select round(1.2345,3) as rounded; 

select round(power(27,1/3),1);

select power(3,2); 

select sqrt(4);

select log(3); 

select log2(4); 

select bin(100) as "binary"; 

select oct(134) as "octal"; 

select hex(1345) as "hexa-decimal"; 

select mod(20,10) as remainder;

select mod(10,20) as remainder;

select log10(100);

select exp(2);

select rand();
-- 1 to 10 
select ceil(rand()*10); 

select pi(); 

select greatest(1,2,3,4,5,6,7,8,9,10); 

select least(1,2,3,4,5,6,7,8,9,10);

select abs(10);

select abs(-10);
/* ----------------------------end session------------------------------ */

/* ------------------------Date And Time FUnction----------------------- */
select
	  orderid,
      orderdate,
      shipdate,
      creationtime
from orders;


select curdate(); -- return current date. 
select curtime(); -- return current time.
select sysdate(); -- return today date and time.
select current_timestamp(); -- return today date and time.
select now(); -- return today date and time.
select date(now()); -- extract the date from now().
select date(curdate()); -- extract the date from currdate().
select day(curdate());  -- return today day of month.
select dayname(curdate()); -- return which day today from ths week.
select month(curdate());   -- return which month in our calander.
select monthname(curdate()); -- return month name.
select dayofmonth(curdate()); -- return date.
select dayofweek(curdate());  -- return how many week .
select hour(curtime()); -- return hour.
select minute(curtime()); -- return minute.
select second(curtime());  -- return second.
select date_format(curdate(),"%Y"); -- extract the year.
select date_format(curdate(),"%m"); -- extract the month.
select date_format(curdate(),"%d"); -- extract the date.
select date_format(curdate(),"%Y-%m-%d"); -- set the date like year-month-date.
select date_format(sysdate(),"%H"); -- extract the hour.
select date_format(sysdate(),"%i"); -- extract the minute.
select date_format(sysdate(),"%S"); -- extract the second.
select date_format(sysdate(),"%p");  -- return am/pm.
select datediff(curdate(),"2003-02-02") as days; -- return total days.
select floor(datediff(curdate(),"2004-05-13")/365) as age; -- return total days to age.
select date_add(curdate(),interval 10 day); -- add currdate + 10 days.
select date_add(curdate(),interval 10 year); -- add currdate + 10 years.
select date_add(curdate(),interval 10 month); -- add currdate + 10 month.
select date_add(curdate(),interval -10 day);  -- add currdate + (-10) days (subtract).
select date_add(curdate(),interval -10 year); -- add currdate + (-10) years (subtract).
select date_add(curdate(),interval -10 month); -- add currdate + (-10) months (subtract).
select date_sub(curdate(),interval 10 day);  --  sub currdate - 10 days.
select date_sub(curdate(),interval -10 day); -- sub currdate - (-10) (addition).

-- how many order are placed in each year.
select
      count(*) as total, 
      year(shipdate) as y
from orders
group by year(shipdate);

-- how many order are placed in each month.
select
      month(shipdate) as m,
      count(*)  as total
from orders
group by month(shipdate);

-- show all orders that were placed during the month of february.
select
     orderid,
     orderdate
from orders
where month(orderdate)=2;

-- show creation time using following format. 
-- format is wed-jan-2025 , 12:34:56 pm.

select 
      dayname(creationtime) as day
      

