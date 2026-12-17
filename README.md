# hotel-reservation-database-Project

This is my database project for the B103 module. I built a hotel reservation database in MySQL using DBeaver to keep track of guests, rooms, bookings, and payments in one organized place.

## What Is Inside This Repository
- `01_schema.sql` — Creates the database (`hotel_reservation_db`) and the 5 tables with their primary and foreign keys.
- `02_seed_data.sql` — Adds sample data into each table so I could test everything.
- `03_queries.sql` — Contains 6 SQL queries to check available rooms, view bookings with guest names, add up payments, update a reservation status, count bookings by status, and delete a test reservation.
- `hotel_reservation_db diagram.png` — The ER diagram showing how all 5 tables connect to each other.

## Tables Used
- `room_types` — Stores room categories (like Single, Double, Suite), nightly rates, and max guests.
- `rooms` — Stores each room number, floor, and status (Available or Occupied), linked to its room type.
- `guests` — Stores guest contact details like name, email, phone, and country.
- `reservations` — Connects a guest to a room with check-in/check-out dates, total price, and booking status.
- `payments` — Tracks payments made for each reservation, including amount, method, and status.

## How to Run It
1. Open MySQL / DBeaver and run `01_schema.sql` to create the database and tables.
2. Run `02_seed_data.sql` to insert the sample data.
3. Run the queries in `03_queries.sql` one by one to see the results.
