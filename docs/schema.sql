-- Schema for SRS-BA-001 v0.2 (SQLite, draft)
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY, full_name TEXT NOT NULL,
  username TEXT NOT NULL UNIQUE, password_hash TEXT NOT NULL,
  role TEXT NOT NULL,              -- roles not decided yet (D-10)
  active INTEGER NOT NULL DEFAULT 1,
  failed_logins INTEGER NOT NULL DEFAULT 0, locked_until TEXT
);
CREATE TABLE IF NOT EXISTS buses (
  id INTEGER PRIMARY KEY, reg_number TEXT NOT NULL UNIQUE,
  capacity INTEGER NOT NULL CHECK (capacity > 0)
);
CREATE TABLE IF NOT EXISTS bus_seats (
  bus_id INTEGER NOT NULL REFERENCES buses(id), seat_no TEXT NOT NULL,
  PRIMARY KEY (bus_id, seat_no)
);
CREATE TABLE IF NOT EXISTS departures (
  id INTEGER PRIMARY KEY, bus_id INTEGER NOT NULL REFERENCES buses(id),
  direction TEXT NOT NULL CHECK (direction IN ('Buea-Douala','Douala-Buea')),
  departs_at TEXT NOT NULL, capacity INTEGER NOT NULL CHECK (capacity > 0),
  status TEXT NOT NULL DEFAULT 'Scheduled'
    CHECK (status IN ('Scheduled','Delayed','Departed','Cancelled'))
);
CREATE TABLE IF NOT EXISTS bookings (
  id INTEGER PRIMARY KEY, reference TEXT NOT NULL UNIQUE,
  departure_id INTEGER NOT NULL REFERENCES departures(id),
  seat_no TEXT, passenger_name TEXT NOT NULL, passenger_phone TEXT NOT NULL,
  pickup TEXT NOT NULL, dropoff TEXT NOT NULL,
  amount_due INTEGER NOT NULL CHECK (amount_due >= 0),   -- XAF
  status TEXT NOT NULL DEFAULT 'Held'
    CHECK (status IN ('Held','Confirmed','Boarded','No-show','Cancelled','Expired')),
  held_until TEXT, late_reason TEXT, told_at TEXT, told_how TEXT,
  created_by INTEGER NOT NULL REFERENCES users(id),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE UNIQUE INDEX IF NOT EXISTS one_active_booking_per_seat ON bookings (departure_id, seat_no)
  WHERE status IN ('Held','Confirmed','Boarded');

CREATE TABLE IF NOT EXISTS parcels (
  id INTEGER PRIMARY KEY, reference TEXT NOT NULL UNIQUE,
  sender_name TEXT NOT NULL, sender_phone TEXT NOT NULL,
  receiver_name TEXT NOT NULL, receiver_phone TEXT NOT NULL,
  destination TEXT NOT NULL, description TEXT NOT NULL, photo_path TEXT,
  weight_kg REAL NOT NULL CHECK (weight_kg > 0),
  fee INTEGER NOT NULL CHECK (fee >= 0),
  status TEXT NOT NULL DEFAULT 'Registered'
    CHECK (status IN ('Registered','Loaded','In transit','Arrived','Collected')),
  departure_id INTEGER REFERENCES departures(id),
  holder_id INTEGER NOT NULL REFERENCES users(id),
  received_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  collected_by TEXT, collected_at TEXT, collection_proof TEXT
);
CREATE TABLE IF NOT EXISTS handovers (
  id INTEGER PRIMARY KEY, parcel_id INTEGER NOT NULL REFERENCES parcels(id),
  from_user INTEGER NOT NULL REFERENCES users(id),
  to_user INTEGER NOT NULL REFERENCES users(id),
  offered_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, accepted_at TEXT
);
CREATE TABLE IF NOT EXISTS parcel_exceptions (
  id INTEGER PRIMARY KEY, parcel_id INTEGER NOT NULL REFERENCES parcels(id),
  kind TEXT NOT NULL CHECK (kind IN ('Missing','Damaged','Delayed')),
  opened_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  closed_at TEXT, closing_note TEXT,
  CHECK (closed_at IS NULL OR closing_note IS NOT NULL)
);
CREATE TABLE IF NOT EXISTS payments (
  id INTEGER PRIMARY KEY,
  booking_id INTEGER REFERENCES bookings(id),
  parcel_id INTEGER REFERENCES parcels(id),
  amount INTEGER NOT NULL,         -- negative for a reversal
  method TEXT NOT NULL, transaction_id TEXT UNIQUE,
  reverses_id INTEGER UNIQUE REFERENCES payments(id), reason TEXT,
  recorded_by INTEGER NOT NULL REFERENCES users(id),
  paid_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CHECK ((booking_id IS NULL) <> (parcel_id IS NULL)),
  CHECK (reverses_id IS NULL OR reason IS NOT NULL)
);
CREATE TABLE IF NOT EXISTS tariff_bands (
  id INTEGER PRIMARY KEY, max_weight_kg REAL NOT NULL, fee INTEGER NOT NULL
);
CREATE TABLE IF NOT EXISTS complaints (
  id INTEGER PRIMARY KEY,
  booking_id INTEGER REFERENCES bookings(id),
  departure_id INTEGER REFERENCES departures(id),
  parcel_id INTEGER REFERENCES parcels(id),
  description TEXT NOT NULL, assigned_to INTEGER NOT NULL REFERENCES users(id),
  status TEXT NOT NULL DEFAULT 'Open'
);
CREATE TABLE IF NOT EXISTS audit_log (
  id INTEGER PRIMARY KEY, user_id INTEGER REFERENCES users(id),
  action TEXT NOT NULL, entity TEXT NOT NULL, entity_id INTEGER,
  old_value TEXT, new_value TEXT,
  at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
