CREATE TABLE flights (
    id           bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    flight_no    text   NOT NULL CHECK (flight_no ~ '^[A-Z0-9]{2}[0-9]{1,4}$'),
    origin       text   NOT NULL REFERENCES airports (code),
    destination  text   NOT NULL REFERENCES airports (code),
    aircraft_id  bigint NOT NULL REFERENCES aircraft (id),
    departs_at   timestamptz NOT NULL,
    arrives_at   timestamptz NOT NULL,
    base_price   numeric(10, 2) NOT NULL CHECK (base_price > 0),
    status       text NOT NULL DEFAULT 'SCHEDULED'
                 CHECK (status IN ('SCHEDULED', 'DELAYED', 'CANCELLED', 'DEPARTED', 'ARRIVED')),

    CHECK (origin <> destination),
    CHECK (arrives_at > departs_at),
    UNIQUE (flight_no, departs_at)
);

INSERT INTO flights (flight_no, origin, destination, aircraft_id, departs_at, arrives_at, base_price) VALUES
  ('AI101', 'DEL', 'BOM', (SELECT id FROM aircraft WHERE registration = 'VT-EXA'),
   '2026-12-05 06:00 Asia/Kolkata', '2026-12-05 08:10 Asia/Kolkata', 5499.00),

  ('AI102', 'BOM', 'DEL', (SELECT id FROM aircraft WHERE registration = 'VT-EXA'),
   '2026-12-05 10:00 Asia/Kolkata', '2026-12-05 12:15 Asia/Kolkata', 5699.00),

  ('6E201', 'DEL', 'BLR', (SELECT id FROM aircraft WHERE registration = 'VT-EXB'),
   '2026-12-05 07:30 Asia/Kolkata', '2026-12-05 10:15 Asia/Kolkata', 6299.00),

  ('AI995', 'DEL', 'DXB', (SELECT id FROM aircraft WHERE registration = 'VT-BXC'),
   '2026-12-05 20:00 Asia/Kolkata', '2026-12-05 22:10 Asia/Dubai', 14999.00);


SELECT f.flight_no,
       f.origin,
       f.departs_at AT TIME ZONE o.timezone AS local_departure,
       f.destination,
       f.arrives_at AT TIME ZONE d.timezone AS local_arrival,
       f.arrives_at - f.departs_at          AS duration
FROM flights f
JOIN airports o ON o.code = f.origin
JOIN airports d ON d.code = f.destination
ORDER BY f.departs_at;