-- USERS
CREATE TABLE users (
    user_id TEXT,
    name TEXT,
    phone_number TEXT,
    mail_id TEXT,
    billing_address TEXT
);

INSERT INTO users VALUES
('u1', 'John Doe', '9999999999', 'john@example.com', 'Address1'),
('u2', 'Sam Smith', '8888888888', 'sam@example.com', 'Address2');


-- BOOKINGS
CREATE TABLE bookings (
    booking_id TEXT,
    booking_date TEXT,
    room_no TEXT,
    user_id TEXT
);

INSERT INTO bookings VALUES
('b1', '2021-11-10 10:00:00', 'R1', 'u1'),
('b2', '2021-11-15 12:00:00', 'R2', 'u1'),
('b3', '2021-10-05 09:00:00', 'R3', 'u2');


-- ITEMS
CREATE TABLE items (
    item_id TEXT,
    item_name TEXT,
    item_rate INTEGER
);

INSERT INTO items VALUES
('i1', 'Paratha', 20),
('i2', 'Veg Curry', 100),
('i3', 'Rice', 50);


-- BOOKING COMMERCIALS
CREATE TABLE booking_commercials (
    id TEXT,
    booking_id TEXT,
    bill_id TEXT,
    bill_date TEXT,
    item_id TEXT,
    item_quantity REAL
);

INSERT INTO booking_commercials VALUES
('c1', 'b1', 'bill1', '2021-11-10 12:00:00', 'i1', 2),
('c2', 'b1', 'bill1', '2021-11-10 12:00:00', 'i2', 1),
('c3', 'b2', 'bill2', '2021-11-15 13:00:00', 'i2', 5),
('c4', 'b3', 'bill3', '2021-10-05 10:00:00', 'i3', 30);