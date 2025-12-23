-- Query 1: JOIN
select
    booking_id,
    users.name as "customer_name",
    vehicles.name as "vehicle_name",
    start_date,
    end_date,
    bookings.status
from
    bookings
    join users on bookings.user_id = users.user_id
    join vehicles on bookings.vehicle_id = vehicles.vehicle_id;

-- Query 2: EXISTS

select * from vehicles where not status = 'rented';

-- Query 3: WHERE
select *
from vehicles
where
    status = 'available'
    and type = 'car';

-- Query 4: GROUP BY and HAVING

select vehicles.name, count(*)
from bookings
    join vehicles on bookings.vehicle_id = vehicles.vehicle_id
group by
    vehicles.name
having
    count(*) > 2;