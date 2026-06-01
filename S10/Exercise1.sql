USE accommodation;

-- Exercise1: Add property_details column of type JSON to property table

-- Add JSON column to store flexible property details
ALTER TABLE property
ADD COLUMN property_details JSON;
