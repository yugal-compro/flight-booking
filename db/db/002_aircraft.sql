CREATE TABLE aircraft_models (
    id    bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    code  text NOT NULL UNIQUE,
    name  text NOT NULL
);

CREATE TABLE aircraft (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    registration  text NOT NULL UNIQUE,
    model_id      bigint NOT NULL REFERENCES aircraft_models (id) ON DELETE RESTRICT
);

CREATE TABLE seats (
    model_id  bigint NOT NULL REFERENCES aircraft_models (id) ON DELETE CASCADE,
    seat_no   text   NOT NULL CHECK (seat_no ~ '^[0-9]{1,2}[A-K]$'),
    cabin     text   NOT NULL CHECK (cabin IN ('ECONOMY', 'PREMIUM_ECONOMY', 'BUSINESS', 'FIRST')),
    PRIMARY KEY (model_id, seat_no)
);

INSERT INTO aircraft_models (code, name) VALUES
  ('A320N', 'Airbus A320neo'),
  ('B738',  'Boeing 737-800');

INSERT INTO aircraft (registration, model_id) VALUES
  ('VT-EXA', (SELECT id FROM aircraft_models WHERE code = 'A320N')),
  ('VT-EXB', (SELECT id FROM aircraft_models WHERE code = 'A320N')),
  ('VT-BXC', (SELECT id FROM aircraft_models WHERE code = 'B738'));