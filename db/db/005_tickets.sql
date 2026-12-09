CREATE TABLE tickets (
    id            bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    passenger_id  bigint NOT NULL REFERENCES passengers (id) ON DELETE CASCADE,
    flight_id     bigint NOT NULL REFERENCES flights (id),
    seat_no       text   NOT NULL,
    price         numeric(10, 2) NOT NULL CHECK (price >= 0),
    status        text   NOT NULL DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'CANCELLED')),
    created_at    timestamptz NOT NULL DEFAULT now()
);

CREATE UNIQUE INDEX one_active_ticket_per_seat
    ON tickets (flight_id, seat_no)
    WHERE status = 'ACTIVE';

CREATE UNIQUE INDEX one_active_seat_per_passenger
    ON tickets (flight_id, passenger_id)
    WHERE status = 'ACTIVE';

CREATE INDEX tickets_passenger_id_idx ON tickets (passenger_id);