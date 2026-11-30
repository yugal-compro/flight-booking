CREATE TABLE bookings (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pnr            text NOT NULL UNIQUE CHECK (pnr ~ '^[A-Z0-9]{6}$'),
    contact_email  text NOT NULL CHECK (contact_email ~ '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
    contact_phone  text,
    status         text NOT NULL DEFAULT 'PENDING'
                   CHECK (status IN ('PENDING', 'CONFIRMED', 'CANCELLED')),
    created_at     timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE passengers (
    id             bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    booking_id     bigint NOT NULL REFERENCES bookings (id) ON DELETE CASCADE,
    first_name     text NOT NULL,
    last_name      text NOT NULL,
    date_of_birth  date NOT NULL CHECK (date_of_birth > '1900-01-01')
);

CREATE INDEX passengers_booking_id_idx ON passengers (booking_id);

INSERT INTO bookings (pnr, contact_email, contact_phone)
VALUES ('K7Q2XP', 'rahul@example.com', '+919800000000')
RETURNING id, pnr, status, created_at;

INSERT INTO passengers (booking_id, first_name, last_name, date_of_birth) VALUES
  ((SELECT id FROM bookings WHERE pnr = 'K7Q2XP'), 'Rahul', 'Sharma', '1990-04-12'),
  ((SELECT id FROM bookings WHERE pnr = 'K7Q2XP'), 'Priya', 'Sharma', '1992-08-30');


SELECT b.pnr, b.status, p.first_name, p.last_name
FROM bookings b
JOIN passengers p ON p.booking_id = b.id
ORDER BY b.pnr, p.last_name, p.first_name;

SELECT b.pnr, b.status, count(p.id) AS passenger_count
FROM bookings b
LEFT JOIN passengers p ON p.booking_id = b.id
GROUP BY b.pnr, b.status
ORDER BY b.pnr;