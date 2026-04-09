
DROP TABLE IF EXISTS clinics;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS expenses;



CREATE TABLE clinics (
    cid TEXT,
    clinic_name TEXT,
    city TEXT,
    state TEXT,
    country TEXT
);

INSERT INTO clinics VALUES
('c1', 'ABC Clinic', 'Hyderabad', 'Telangana', 'India'),
('c2', 'XYZ Clinic', 'Chennai', 'Tamil Nadu', 'India');



CREATE TABLE customer (
    uid TEXT,
    name TEXT,
    mobile TEXT
);

INSERT INTO customer VALUES
('u1', 'John', '9999999999'),
('u2', 'Sam', '8888888888');



CREATE TABLE clinic_sales (
    oid TEXT,
    uid TEXT,
    cid TEXT,
    amount INTEGER,
    datetime TEXT,
    sales_channel TEXT
);

INSERT INTO clinic_sales VALUES
('o1', 'u1', 'c1', 5000, '2021-09-10 10:00:00', 'online'),
('o2', 'u2', 'c1', 7000, '2021-09-15 12:00:00', 'offline'),
('o3', 'u1', 'c2', 3000, '2021-09-20 14:00:00', 'online');



CREATE TABLE expenses (
    eid TEXT,
    cid TEXT,
    description TEXT,
    amount INTEGER,
    datetime TEXT
);

INSERT INTO expenses VALUES
('e1', 'c1', 'Medicines', 2000, '2021-09-10 08:00:00'),
('e2', 'c2', 'Rent', 1000, '2021-09-12 09:00:00');