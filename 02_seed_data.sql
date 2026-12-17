insert into room_types (type_name, nightly_rate, max_occupancy, description) values
('Single', 75.00, 1, 'Standard single room with one bed'),
('Double', 110.00, 2, 'Room with a double bed for up to two guests'),
('Suite', 185.00, 4, 'Larger room with a living area and extra bed');

INSERT INTO rooms (room_number, floor_number, room_status, type_id) VALUES
('101', 1, 'Available', 1),
('102', 1, 'Occupied', 1),
('201', 2, 'Available', 2),
('301', 3, 'Available', 3);

insert into guests (first_name, last_name, email, phone, country) values
('Lina', 'Weber', 'lina.weber@example.com', '+49 151 1111222', 'Germany'),
('Tariq', 'Mansour', 'tariq.mansour@example.com', '+49 152 3333444', 'Germany'),
('Clara', 'Dupont', 'clara.dupont@example.com', '+33 6 12345678', 'France');

insert into reservations (
    guest_id, room_id, check_in_date, check_out_date,
    num_guests, total_amount, reservation_status
) values
(1, 3, '2026-12-10', '2026-12-13', 2, 330.00, 'Confirmed'),
(2, 2, '2026-12-01', '2026-12-04', 1, 225.00, 'Checked-In'),
(3, 4, '2026-12-15', '2026-12-17', 3, 370.00, 'Pending');

insert into payments (
    reservation_id, payment_date, amount, payment_method, payment_status
) values
(1, '2026-12-02', 330.00, 'Card', 'Paid'),
(2, '2026-12-01', 112.50, 'Cash', 'Partial');

select * from room_types;
select * from rooms;
select * from guests;
select * from reservations;
select * from payments;

delete from payments where payment_id in (3, 4)
