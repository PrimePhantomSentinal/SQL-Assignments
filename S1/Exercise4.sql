use accommodation;
select property_id,  SUBSTR(property_name, 1, 5) as short_code from property;