-- SeatBook schema (SQLite), follows the ER diagram in seatbook-diagrams.pdf
PRAGMA foreign_keys = ON;

CREATE TABLE branches (
  id   INTEGER PRIMARY KEY,
  name TEXT NOT NULL UNIQUE
);

CREATE TABLE users (
  id            INTEGER PRIMARY KEY,
  full_name     TEXT NOT NULL,
  username      TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  role          TEXT NOT NULL CHECK (role IN ('clerk','manager')),
  branch_id     INTEGER NOT NULL REFERENCES branches(id),
  active        INTEGER NOT NULL DEFAULT 1 CHECK (active IN (0,1))
);

CREATE TABLE routes (
  id             INTEGER PRIMARY KEY,
  origin_id      INTEGER NOT NULL REFERENCES branches(id),
  destination_id INTEGER NOT NULL REFERENCES branches(id),
  fare           INTEGER NOT NULL CHECK (fare > 0),
  CHECK (origin_id <> destination_id)
);

CREATE TABLE buses (
  id         INTEGER PRIMARY KEY,
  reg_number TEXT NOT NULL UNIQUE,
  seat_count INTEGER NOT NULL CHECK (seat_count > 0)
);

CREATE TABLE trips (
  id          INTEGER PRIMARY KEY,
  route_id    INTEGER NOT NULL REFERENCES routes(id),
  bus_id      INTEGER NOT NULL REFERENCES buses(id),
  departs_at  TEXT NOT NULL,
  expected_at TEXT,
  departed_at TEXT,
  status      TEXT NOT NULL DEFAULT 'Scheduled'
              CHECK (status IN ('Scheduled','Delayed','Departed'))
);

CREATE TABLE bookings (
  id              INTEGER PRIMARY KEY,
  booking_code    TEXT NOT NULL UNIQUE,
  ticket_no       TEXT UNIQUE,                   -- set when confirmed
  trip_id         INTEGER NOT NULL REFERENCES trips(id),
  user_id         INTEGER REFERENCES users(id),  -- empty if online
  seat_no         INTEGER NOT NULL CHECK (seat_no > 0),
  passenger_name  TEXT NOT NULL,
  passenger_phone TEXT NOT NULL,
  channel         TEXT NOT NULL CHECK (channel IN ('online','counter','phone','whatsapp')),
  fare            INTEGER NOT NULL,
  payment_method  TEXT CHECK (payment_method IN ('cash','momo','orange')),
  transaction_id  TEXT,
  status          TEXT NOT NULL DEFAULT 'Held'
                  CHECK (status IN ('Held','Payment sent','Confirmed','Cancelled','Expired')),
  held_until      TEXT,
  refund_amount   INTEGER,
  created_at      TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
  cancelled_at    TEXT
);

-- one live booking per seat per trip
CREATE UNIQUE INDEX one_live_booking_per_seat ON bookings (trip_id, seat_no)
  WHERE status IN ('Held','Payment sent','Confirmed');

CREATE TABLE parcels (
  id             INTEGER PRIMARY KEY,
  tracking_code  TEXT NOT NULL UNIQUE,
  origin_id      INTEGER NOT NULL REFERENCES branches(id),
  destination_id INTEGER NOT NULL REFERENCES branches(id),
  trip_id        INTEGER REFERENCES trips(id),   -- empty until loaded
  sender_name    TEXT NOT NULL,
  sender_phone   TEXT NOT NULL,
  receiver_name  TEXT NOT NULL,
  receiver_phone TEXT NOT NULL,
  description    TEXT,
  weight_kg      REAL NOT NULL CHECK (weight_kg > 0 AND weight_kg <= 50),
  fee            INTEGER NOT NULL,
  payment_method TEXT CHECK (payment_method IN ('cash','momo','orange')),
  transaction_id TEXT,
  status         TEXT NOT NULL DEFAULT 'Registered'
                 CHECK (status IN ('Registered','Loaded','Arrived','Receiver informed','Collected','Lost','Damaged')),
  collected_by   TEXT,
  collected_at   TEXT
);

CREATE TABLE parcel_events (
  id         INTEGER PRIMARY KEY,
  parcel_id  INTEGER NOT NULL REFERENCES parcels(id),
  user_id    INTEGER NOT NULL REFERENCES users(id),
  status     TEXT NOT NULL,
  note       TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE parcel_fee_bands (
  id            INTEGER PRIMARY KEY,
  max_weight_kg REAL NOT NULL,
  base_fee      INTEGER NOT NULL,
  extra_per_kg  INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE audit_log (
  id         INTEGER PRIMARY KEY,
  user_id    INTEGER REFERENCES users(id),       -- empty if online
  action     TEXT NOT NULL,
  entity     TEXT NOT NULL,
  entity_id  INTEGER NOT NULL,
  details    TEXT,
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
