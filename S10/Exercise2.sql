INSERT INTO property
(property_id, owner_id, property_name, location, price_per_night, availability_status, property_details)
VALUES
(
  101,
  1,
  'Coral Reef Resort',
  'Goa',
  5000,
  'available',
  JSON_OBJECT(
    'Year Built', 2018,
    'Room Types', JSON_ARRAY('Standard', 'Deluxe', 'Family Suite'),
    'Accessibility', JSON_OBJECT(
        'Wheelchair Accessible', true,
        'Elevator', true
    )
  )
),
(
  102,
  2,
  'Hilltop Retreat',
  'Mussoorie',
  4000,
  'available',
  JSON_OBJECT(
    'Room Types', JSON_ARRAY('Single', 'Double', 'Penthouse'),
    'Accessibility', JSON_OBJECT(
        'Wheelchair Accessible', false,
        'Elevator', true
    )
  )
),
(
  103,
  3,
  'Riverside Lodge',
  'Kerala',
  7000,
  'available',
  JSON_OBJECT(
    'Year Built', 2021,
    'Room Types', JSON_ARRAY('Studio', 'Cottage')
  )
);
