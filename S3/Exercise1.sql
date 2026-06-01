-- Task 1 shows the toal sum of the revenue collected from booking
use accommodation;
select sum(total_amount) from booking;

-- Task 2 shows the highest revenue collected
SELECT total_amount
FROM booking
ORDER BY total_amount DESC
LIMIT 1;

-- Task 3 displays sum of the booking amount in the month of december
SELECT SUM(total_amount)
FROM booking
WHERE MONTH(check_in_date) = 12;

-- Task 4 it displays the count of bookings that were booked in december and confirmed.
select count(distinct booking_id) 
from booking
where MONTH(check_in_date) = 12 and status = "confirmed";
