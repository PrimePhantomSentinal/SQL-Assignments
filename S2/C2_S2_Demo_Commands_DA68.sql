-- Apply order by to sort the products based on price
USE retail;
select product_id, product_name, price from product ORDER BY price DESC;

-- Default sorting will be done in ascending order
select product_id, product_name, price from product ORDER BY price;

-- Display top 10 most expensive products
select product_id, product_name, price from product ORDER BY price DESC LIMIT 5;

-- INNER JOIN
select * from product p INNER JOIN  rating r ON p.product_id = r.product_id;

select p.product_name, r.rating, r.review from product p JOIN rating r ON p.product_id = r.product_id;

-- Demo Sprint 2
-- Identify discounts applied to products that have been sold
-- INNER JOIN or JOIN both are same coomands
select p.product_name, d.discount_percentage, oi.quantity
FROM order_item oi
INNER JOIN product p ON oi.product_id = p.product_id
JOIN discount d ON p.product_id = d.product_id;

-- Display a report showing all products purchased by customers, along with their 
-- ratings and feedback
SELECT o.order_id, p.product_name, r.rating, r.review 
FROM `order` o
INNER JOIN order_item oi ON o.order_id = oi.order_id
JOIN product p ON oi.product_id = p.product_id
JOIN rating r ON p.product_id = r.product_id
AND o.customer_id = r.customer_id;

-- OUTER JOIN - LEFT and RIGHT Join
-- Retrieve all customers and their orders, even if they haven't placed any
SELECT c.customer_name, o.order_id, o.total_amount
FROM customer c LEFT OUTER JOIN  `order` o 
ON c.customer_id = o.customer_id;

-- Retrieve all orders and their product details, including orders with products that are not listed
SELECT o.order_id, p.product_id
FROM `order` o RIGHT OUTER JOIN order_item oi 
ON o.order_id = oi.order_id
RIGHT JOIN product p ON oi.product_id = p.product_id;
















