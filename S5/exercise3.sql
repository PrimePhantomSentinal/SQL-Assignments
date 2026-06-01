-- Task 1: Speed up date-range searches on bookings
CREATE INDEX idx_booking_check_in_date
ON booking (check_in_date);

-- Task 2: Speed up property searches by location
CREATE INDEX idx_property_location
ON property (location);

-- Task 3: Speed up review filtering based on rating
CREATE INDEX idx_review_rating
ON review (rating);

