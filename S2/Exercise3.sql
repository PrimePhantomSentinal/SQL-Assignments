-- Task: Write a query to display property_name, rating, and review_text by combining the property and review tables.

use accommodation;

select p.property_name, r.rating, r.review_text
from property p 
inner join review r on p.property_id = r.property_id;
