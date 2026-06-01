use accommodation;
-- Task 1 Calculates the total amount Ravi Kumar has spent on bookings.
select sum(b.total_amount) as total_spent
from booking b
join customer c on b.customer_id = c.customer_id
where first_name = 'ravi' and last_name = 'kumar';

-- Task 2 This query retrieves the highest and the lowest booking amount spent by Mr.Ravi Kumar
select max(b.total_amount) as Highest_spend,
	   Min(b.total_amount) as Lowest_spend
from booking b
join customer c on b.customer_id = c.customer_id
where first_name = 'ravi' and last_name = 'kumar';

-- Task 3 In this query we are retrieving customers that don't have never booked.
select c.customer_id, c.first_name, c.last_name 
from customer c 
left join booking b on c.customer_id = b.customer_id
where b.customer_id is null;

-- Task 4 This taask counts the number of confirmed and pending bookings
SELECT 
    status,
    COUNT(*) AS total_bookings
FROM booking
GROUP BY status;


