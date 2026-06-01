--  Task: Write a query to display the first_name, last_name, property_name and rating by combining the ustomer, review abd property tables.
use accommodation;

select c.first_name,c.last_name,p.property_name,r.rating
from  review r
inner join customer c on r.customer_id = c.customer_id
join  property p on r.property_id = p.property_id;

