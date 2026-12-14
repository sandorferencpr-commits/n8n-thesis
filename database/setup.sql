-- 1. Saját séma létrehozása (ha még nem létezik)
CREATE SCHEMA IF NOT EXISTS booking_system;

-- 2. Termek táblájának létrehozása
CREATE TABLE IF NOT EXISTS booking_system.rooms (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    capacity INT NOT NULL,
    calendar_path VARCHAR(255) NOT NULL UNIQUE
);

-- 3. Naptár regisztrálása a DaviCAL belsõ 'collection' táblájába
-- Itt feltételezzük, hogy az 'admin' user_no-ja 1. 
-- Ha nem biztos, az alábbi lekérdezés megmondja: SELECT user_no FROM usr WHERE username = 'admin';
INSERT INTO public.collection (user_no, dav_name, dav_displayname, is_calendar, public_events_only)
VALUES (1, '/admin/targyalo1/', 'Tárgyaló 1', true, false)
ON CONFLICT (dav_name) DO NOTHING;

-- 4. A terem rögzítése a mi keresõrendszerünkben
INSERT INTO booking_system.rooms (name, capacity, calendar_path)
VALUES ('Tárgyaló 1', 10, 'targyalo1')
ON CONFLICT (calendar_path) DO NOTHING;

-- 5. Jogosultság biztosítása (opcionális, ha az n8n külön júzerrel lépne be)
GRANT USAGE ON SCHEMA booking_system TO admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA booking_system TO admin;