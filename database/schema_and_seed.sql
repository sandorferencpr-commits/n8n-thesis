CREATE SCHEMA IF NOT EXISTS booking_system;

CREATE TABLE IF NOT EXISTS booking_system.rooms (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO booking_system.rooms (name, capacity, created_at) VALUES
    ('Konferencia terem', 20, '2026-04-10 13:04:52.372392'),
    ('Tárgyaló 1', 8, '2026-04-10 13:04:52.372392'),
    ('Oktató terem', 30, '2026-04-10 13:04:52.372392'),
    ('Kisterem', 10, '2026-11-03 21:30:09.900337'),
    ('Előadó 1', 50, '2026-11-03 21:30:09.900337'),
    ('Tanácsterem', 25, '2026-11-03 21:30:09.900337'),
    ('Gépterem', 35, '2026-11-03 21:30:09.900337'),
    ('Kutatói Lab', 3, '2026-11-03 21:30:09.900337')
ON CONFLICT (name) DO NOTHING;