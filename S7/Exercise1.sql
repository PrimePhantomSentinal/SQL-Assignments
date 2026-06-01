-- EXERCISE 1 — Create Schemas Using DDL Commands

use accommodation;
CREATE TABLE promotion (
    promotion_id INT PRIMARY KEY AUTO_INCREMENT,
    promotion_title VARCHAR(100) NOT NULL,
    discount_percentage DECIMAL(5,2) 
        CHECK (discount_percentage BETWEEN 0 AND 100),
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    property_id INT,
    CONSTRAINT fk_promotion_property
        FOREIGN KEY (property_id)
        REFERENCES property(property_id)
);

