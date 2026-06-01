-- Single line comment
-- MySQL is not a case sensitive language
-- List all tables from Retail database
USE Retail;
SHOW databases;
SHOW tables;

/* Multi-line Comment
DML : Data Manipulation Language
DDL : Data Definition Language
*/

-- Displays all the records from a customer table
SELECT * from customer;

-- Displays the specific columns from customer table
SELECT customer_name, city from customer;

-- Apply "where" clause using comparison operator
SELECT * from product where price = 70000.00;

SELECT * from product where price <= 10000;

SELECT * from rating where rating > 4;

-- Apply Not equal to operator
SELECT * from product where brand <> "Samsung";

-- Between Operator
select * from product where price BETWEEN 10000 AND 20000;

-- Apply "where" clause with Logical operator
-- AND operator
/* Truth Table
1 1 1
1 0 0
0 1 0
0 0 0
*/
SELECT * from product where brand = "Samsung" AND price > 10000;
-- OR Operator
/* TRUTH Table for OR
1 1 1
1 0 1
0 1 1
0 0 0
*/
SELECT * from product where brand = "Samsung" OR brand = "Nokia";

SELECT * from product where brand = "Puma" OR brand = "Allen Solly" AND price < 700;

-- Apply where clause with LIKE operator
SELECT customer_name, email from customer where customer_name LIKE "__A%";
SELECT customer_name, email from customer where customer_name LIKE "K%";
SELECT customer_name, email from customer where customer_name LIKE "A__%";

select * from rating where review LIKE "%GOOD%" OR review LIKE "%Excellent%";

-- IN Operator
select * from customer where city IN("Delhi", "Mumbai", "Banglore");

-- NULL records
select * from rating where review IS NULL;

-- String Function
select * from customer where customer_name = "Kabir Iyer";

-- SUBSTR is a fucnion used to retrieve a part of string from specific column 
-- here it is a city column
select customer_name, city , SUBSTR(city, -3 , 2) as reward_code from customer;

-- Date Function
-- `` backstick operator
select order_id, customer_id, month(order_date) as order_month from `order`
where MONTH(order_date) = 12 AND YEAR(order_date) = 2024;

select order_id, customer_id, order_date from `order`
where MONTH(order_date) = 12 AND YEAR(order_date) = 2024;

-- Today's date
select NOW() as current_datetime;

select order_id, customer_id, date_format(order_date, "%d-%m-%Y") as order_date 
from `order`;

select order_id, customer_id, date_format(order_date, "%d-%M-%Y") as order_date 
from `order`;

-- Merge the two columns
select CONCAT(brand, "-" , price) as Product_Info from product;

select UPPER(customer_name) as Customer_name from customer;

select LOWER(customer_name) as Customer_name from customer;

-- Create a product code
select CONCAT(UPPER(SUBSTR(product_name, 1, 2)), "-MOB") AS Product_code from product;



















