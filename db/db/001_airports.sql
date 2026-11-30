CREATE TABLE airports (
    code      text PRIMARY KEY CHECK (code ~ '^[A-Z]{3}$'),
    name      text NOT NULL,
    city      text NOT NULL,
    country   text NOT NULL CHECK (country ~ '^[A-Z]{2}$'),
    timezone  text NOT NULL
);

INSERT INTO airports (code, name, city, country, timezone) VALUES
  ('DEL', 'Indira Gandhi International Airport',              'Delhi',     'IN', 'Asia/Kolkata'),
  ('BOM', 'Chhatrapati Shivaji Maharaj International Airport', 'Mumbai',    'IN', 'Asia/Kolkata'),
  ('BLR', 'Kempegowda International Airport',                 'Bengaluru', 'IN', 'Asia/Kolkata'),
  ('DXB', 'Dubai International Airport',                      'Dubai',     'AE', 'Asia/Dubai');

SELECT * FROM airports;