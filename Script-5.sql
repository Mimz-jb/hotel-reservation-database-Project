-- 1. see available rooms and prices
select r.room_number, r.floor_number, rt.type_name, rt.nightly_rate
from rooms r
join room_types rt on r.type_id = rt.type_id
where r.room_status = 'Available';

-- 2. check bookings with guest names and rooms
select res.reservation_id, g.first_name, g.last_name, r.room_number,
       res.check_in_date, res.check_out_date, res.reservation_status
from reservations res
join guests g on res.guest_id = g.guest_id
join rooms r on res.room_id = r.room_id;

-- 3. total money paid so far
select sum(amount) as total_collected
from payments
where payment_status in ('Paid', 'Partial');

-- 4. mark reservation 3 as checked in
update reservations
set reservation_status = 'Checked-In'
where reservation_id = 3;

-- 5. count how many reservations have each status
select reservation_status, count(*) as total_reservations
from reservations
group by reservation_status;

-- 6. remove a test reservation by id
delete from reservations
where reservation_id = 6;
