-- Exercise2 Task: Write a query to retrieve property_name and price_per_night from the property table and 
-- sort the results in descending order of the price. 

use accommodation;

select property_name, price_per_night 
from property 
order by price_per_night desc;