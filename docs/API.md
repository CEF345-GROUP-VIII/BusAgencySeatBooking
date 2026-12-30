# API table and traceability (SRS-BA-001 v0.2, draft)

All endpoints except login need a logged-in staff user. Role permissions await D-10.
Errors: JSON {"error","message"}; 400 bad data, 401 not logged in, 403 not allowed, 404 not found, 409 conflict (e.g. seat taken).

| Endpoint | Purpose | Page | Requirement | Tables |
|---|---|---|---|---|
| POST /api/auth/login | Log in, lock after 5 failures | 1 | FR-17, NFR-11 | users |
| GET, POST /api/users; PATCH /api/users/:id | Accounts, roles, password reset | 2 | FR-27 | users |
| GET, POST /api/buses | Buses and seats | 3 | FR-22 | buses, bus_seats |
| GET, POST /api/departures | List and create departures | 4, 5 | FR-01 | departures |
| PATCH /api/departures/:id | Delay, change, cancel; list affected | 6 | FR-18, FR-26 | departures, bookings, parcels |
| PATCH /api/bookings/:id/notice | Record how passenger was told | 6 | FR-18 | bookings |
| GET /api/departures/:id/seats | Free seats | 7 | FR-03 | bus_seats, bookings |
| POST /api/bookings | Book and assign seat; check capacity | 7 | FR-02, 04, 05, 23 | bookings |
| GET /api/bookings/:id | Details and confirmation | 8, 10 | FR-06 | bookings, payments |
| PATCH /api/bookings/:id | Amend, confirm or cancel | 10 | FR-08 | bookings, audit_log |
| GET /api/search?q= | Find booking or parcel | 9 | FR-16 | bookings, parcels |
| POST /api/payments | Record a payment | 7, 10, 12 | FR-07 | payments |
| POST /api/payments/:id/reverse | Reverse with reason | 10 | FR-30 | payments |
| GET /api/departures/:id/manifest | Passenger manifest | 11 | FR-09 | bookings |
| PATCH /api/bookings/:id/board | Record boarding | 11 | FR-10 | bookings |
| POST /api/parcels | Register parcel and photo | 12, 13 | FR-11, 12, 19 | parcels, tariff_bands |
| GET /api/parcels/:id | Details and history | 14 | FR-14 | parcels, handovers, audit_log |
| POST /api/parcels/:id/handovers | Offer to another staff member | 15 | FR-13 | handovers |
| PATCH /api/handovers/:id/accept | Receiver accepts | 15 | FR-13 | handovers, parcels |
| POST /api/departures/:id/loading | Load parcels | 16 | FR-24 | parcels |
| PATCH /api/departures/:id/depart | Mark departed, parcels In transit | 16 | FR-14 | departures, parcels |
| POST /api/departures/:id/arrival | Check arrivals, flag missing | 17 | FR-25 | parcels, parcel_exceptions |
| POST /api/parcels/:id/release | Release to receiver | 18 | FR-15 | parcels |
| GET, POST /api/exceptions; PATCH /api/exceptions/:id | Exceptions | 19 | FR-29 | parcel_exceptions |
| GET, PUT /api/tariff | Weight bands | 20 | FR-28 | tariff_bands |
| GET, POST /api/complaints; PATCH /api/complaints/:id | Complaints | 21 | FR-20 | complaints |
| GET /api/summaries | Management summaries | 22 | FR-21 | several |
