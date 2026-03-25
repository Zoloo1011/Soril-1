create database airport_db;

use airport_db;

create table aircrafts(
aircraft_id int auto_increment primary key,
model varchar(100) not null,
capacity int not null check (capacity > 0),
unique(model)
);

create table passengers(
passenger_id int auto_increment primary key,
first_name varchar(250),
last_name varchar(50),
email varchar(100) NOT NULL unique,
phone varchar(20) unique
);

create table flights(
flight_id int auto_increment primary key,
flight_number varchar(20) not null unique,
aircraft_id int not null,
foreign key (aircraft_id) references aircrafts(aircraft_id)
);

create table tickets(
ticket_id int auto_increment primary key,
passenger_id int not null,
flight_id int not null,
seat_number varchar(10) not null,
price DECIMAL(10,2) not null check(price > 0),

unique(flight_id, seat_number),

foreign key (passenger_id) references passengers(passenger_id),
foreign key (flight_id) references flights(flight_id)
);


insert into aircrafts(model, capacity) values
('AirRed','100'),
('AirBlue','150');

insert into passengers (first_name, last_name, email, phone) values
('Bat','Bold','Bat@gmail.com','99112233'),
('Sara','Smith','sara@gmail.com','88112233');

insert into flights (flight_number, aircraft_id) values
('AB001', 1),
('AB002', 2);

insert into tickets (passenger_id, flight_id, seat_number, price) values
(1 , 1,'A1', 250.00),
(2 , 2,'B1', 300.00);

Select * from aircrafts;
Select * from passengers;
select * from flights;
select * from tickets;

/* Join */
SELECT 
    p.first_name,
    p.last_name,
    f.flight_number,
    a.model AS aircraft_model,
    t.seat_number
FROM tickets t
JOIN passengers p ON t.passenger_id = p.passenger_id
JOIN flights f ON t.flight_id = f.flight_id
JOIN aircrafts a ON f.aircraft_id = a.aircraft_id;

/* Count Group By*/
SELECT 
    f.flight_number,
    COUNT(t.passenger_id) AS total_passengers
FROM flights f
JOIN tickets t ON f.flight_id = t.flight_id
GROUP BY f.flight_number;

/* Most Passenger*/
SELECT 
    f.flight_number,
    COUNT(t.passenger_id) AS total_passengers
FROM flights f
JOIN tickets t ON f.flight_id = t.flight_id
GROUP BY f.flight_number
ORDER BY total_passengers DESC
LIMIT 1;


create user 'admin_user'@'localhost' identified by 'Admin123!';
Grant all privileges on airport_db.* to 'admin_user'@'localhost';

Create user 'report_user'@'localhost' identified by 'Report123!';
Grant select on airport_db.* to 'report_user'@'localhost';

show grants for 'admin_user'@'localhost';
show grants for 'report_user'@'localhost';