create database king
------------------------
use king
------------------------
CREATE TABLE Clients (
    client_id INT PRIMARY KEY,
    clname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address varchar(100)
);
select * from clients
------------------------------------------------------
CREATE TABLE Photographers (
    photographer_id varchar(10)  PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    specialty VARCHAR(100),
    client_id int,
    FOREIGN KEY (client_id) REFERENCES Clients(client_id)
    );
drop table Photographers
-----------------------------------------------------
select * from photographers

------------------------------------------------------
CREATE TABLE Packages (
    package_id varchar(10) PRIMARY KEY,
    package_name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    duration_hrs INT
);
select * from packages
drop table Packages
--------------------------------
-------------------------------------------------------
CREATE TABLE Events (
    event_id varchar(10) PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    event_date DATE NOT NULL,
    location VARCHAR(200),
    photographer_id varchar(10),
    FOREIGN KEY (photographer_id) REFERENCES photographer_id(photographer_id)
);



drop table Events
select*from events
-----------------------------------------------------------
CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    client_id INT NOT NULL,
    client_name varchar(30),
    event_id varchar(10)NOT NULL,
    package_id varchar(10)NOT NULL,
    booking_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (client_id) REFERENCES Clients(client_id),
    FOREIGN KEY (event_id) REFERENCES Events(event_id),
    FOREIGN KEY (package_id) REFERENCES Packages(package_id)
);
drop table Bookings




------------------INSERT QUEIRES --------------
INSERT INTO Clients (client_id,clname, email, phone,address) VALUES

(1, 'vimal', 'vimaladhi@gmail.com', '9876543210', 'Chennai'),
(2, 'nandhu', 'nandhu@gmail.com', '9876543211', 'Bangalore'),
(3, 'dhanush', 'dhanush@gmacategorycategorycategoryCategoryidil.com', '9876543212', 'Hyderabad'),
(4, 'madhu', 'madhu@gmail.com', '9876543213', 'Mumbai'),
(5, 'arjun', 'arjun@gmail.com', '9876543214', 'Delhi'),
(6, 'meena', 'meena@gmail.com', '9876543215', 'Kolkata'),
(7, 'ravi', 'ravi@gmail.com', '9876543216', 'Pune'),
(8, 'sneha', 'sneha@gmail.com', '9876543217', 'Ahmedabad'),
(9, 'karthika', 'karthik@gmail.com', '9876543218', 'Coimbatore'),
(10, 'latha', 'latha@gmail.com', '9876543219', 'Trichy'),
(11, 'akash', 'akash@gmail.com', '9876543220', 'Vellore'),
(12, 'divya', 'divya@gmail.com', '9876543221', 'Erode'),
(13, 'manoj', 'manoj@gmail.com', '9876543222', 'Madurai'),
(14, 'keerthana', 'keerthi@gmail.com', '9876543223', 'Salem');
select * from Clients
----------------------------------------------------------------------------------------------
INSERT INTO Photographers (photographer_id, name, email, phone, specialty, client_id)
VALUES
('sv11', 'boominathan', 'rahul.mehta@gmail.com', '9000000001', 'Wedding', 1),
('sv12', 'vignesh', 'sneha@gmail.com', '9000000002', 'Portrait', 2),
('sv13', 'Aravind', 'aravind.kumar@gmail.com', '9000000003', 'Fashion', 3),
('sv14', 'ajay', 'neha.singh@gmail.com', '9000000004', 'Product', 4),
('sv15', 'vighnesh', 'manoj.reddy@gmail.com', '9000000005', 'Wildlife', 5),
('sv16', 'ragava', 'divya.iyer@gmail.com', '9000000006', 'Wedding', 6),
('sv17', 'yogesh', 'karan.sharma@gmail.com', '9000000007', 'Event', 7),
('sv18', 'yogesh_maddy', 'pooja.das@gmail.com', '9000000008', 'Candid', 8),
('sv19', 'kizhavi', 'ravi.verma@gmail.com', '9000000009', 'Baby Shoot', 9);

----------------------------------------------------------------------------------------------
INSERT INTO Packages (package_id, package_name, price, duration_hrs)
VALUES
('PKG01', 'Wedding Basic', 15000.00, 4),
('PKG02', 'Wedding Premium', 35000.00, 8),
('PKG03', 'Portrait Session', 5000.00, 1),
('PKG04', 'Event Coverage', 12000.00, 3),
('PKG05', 'Fashion Shoot', 25000.00, 5),
('PKG06', 'Baby Shoot', 8000.00, 2),
('PKG07', 'Candid Wedding', 20000.00, 6),
('PKG08', 'Product Photography', 10000.00, 2),
('PKG09', 'Pre-Wedding Shoot', 18000.00, 4),
('PKG10', 'Anniversary Special', 14000.00, 3);
---------------------------------------------------------
INSERT INTO Events (event_id, event_name, event_date, location, photographer_id)
VALUES
('EVT001', 'Vimal & Sneha Wedding', '2025-09-10', 'Chennai Convention Center', 'sv11'),
('EVT002', 'Arjun Portrait Session', '2025-09-15', 'Studio One, Bangalore', 'sv12'),
('EVT003', 'Meena Birthday Bash', '2025-09-20', 'Hyderabad Grand Hall', 'sv13'),
('EVT004', 'Madhu & Latha Engagement', '2025-09-25', 'Mumbai Beach Resort', 'sv14'),
('EVT005', 'Divya Corporate Meet', '2025-09-28', 'Kolkata IT Park Auditorium', 'sv15'),
('EVT006', 'Dhanush Fashion Walk', '2025-10-02', 'Delhi Fashion Street', 'sv16'),
('EVT007', 'Ravi & Keerthana Baby Shower', '2025-10-05', 'Pune Banquet Hall', 'sv17'),
('EVT008', 'Karthika Product Launch', '2025-10-10', 'Coimbatore Trade Center', 'sv18'),
('EVT009', 'Akash Anniversary Party', '2025-10-12', 'Vellore Club House', 'sv19');
--------------------------------------------------------------
INSERT INTO Bookings (booking_id, client_id, client_name, event_id, package_id, booking_date, status)
VALUES
(101, 1, 'vimal', 'EVT001', 'PKG01', '2025-08-20', 'Confirmed'),
(102, 2, 'nandhu', 'EVT002', 'PKG03', '2025-08-21', 'Pending'),
(103, 3, 'dhanush', 'EVT003', 'PKG04', '2025-08-22', 'Confirmed'),
(104, 4, 'madhu', 'EVT004', 'PKG02', '2025-08-22', 'Cancelled'),
(105, 5, 'arjun', 'EVT005', 'PKG07', '2025-08-23', 'Confirmed'), 
(106, 6, 'meena', 'EVT006', 'PKG05', '2025-08-23', 'Pending'),
(107, 7, 'ravi', 'EVT007', 'PKG06', '2025-08-24', 'Confirmed'),
(108, 8, 'sneha', 'EVT008', 'PKG08', '2025-08-24', 'Confirmed'),
(109, 9, 'karthika', 'EVT009', 'PKG10', '2025-08-25', 'Pending');

delete from Clients where client_id=3

=============================================================================================
🔟 Scenario Questions
DESCRIBE Clients;

#drop the packages table
alter table packages drop description 

#change column name and data type
alter table photographers add column location varchar(30)  

List all clients who have made bookings and their booking status.
👉 (Join Clients and Bookings)
SELECT a.client_id, a.clname, b.status
FROM Clients AS a
INNER JOIN Bookings AS b ON a.client_id = b.client_id;

Find the most expensive package booked by any client.
👉 (Use MAX(price) with join on Packages and Bookings)
SELECT MAX(price) AS highprice,a.package_id,a.package_name,b.booking_id
FROM Packages AS a
INNER JOIN Bookings AS b ON a.package_id = b.package_id
GROUP BY a.package_id, a.package_name,b.booking_id

#  Get all events handled by photographer vignesh.
👉 (Join Photographers and Events)
SELECT a.event_id, a.event_name, b.photographer_id
FROM Events AS a
INNER JOIN Photographers AS b ON a.photographer_id=b.photographer_id
WHERE b.name = 'vignesh'

Which clients booked events in September 2025?
👉 (Filter Bookings.booking_date by September month)
select * from Events where event_date between '2025-09-01' and '2025-09-30'

Show the number of bookings for each package.
👉 (Group by package_id in Bookings)

SELECT COUNT(a.package_id), b.booking_id
FROM Packages AS a
INNER JOIN Bookings AS b ON a.package_id=b.package_id
GROUP BY b.booking_id;


List photographers along with their specialties who are assigned to at least one event.
👉 (Join Photographers with Events)
select count(photographer_id),name from photographers as a
inner join Events as b on a.p

Find clients who booked more than one event.
👉 (Use GROUP BY client_id HAVING COUNT(*) > 1)
SELECT COUNT(*) AS booking_count, a.client_id
FROM Bookings AS a
INNER JOIN Clients AS b ON a.client_id = b.client_id
GROUP BY a.client_id
HAVING COUNT(*) >= 1;


Get details of cancelled bookings.
👉 (Filter Bookings where status = 'Cancelled')
select * from Bookings where status='cancelled'


Which event has the highest-priced package booked?
👉 (Join Events, Bookings, Packages and get MAX(price))
SELECT MAX(p.price) AS max_price,b.booking_id,p.package_name
FROM Bookings AS b
INNER JOIN Packages AS p ON b.package_id = p.package_id
INNER JOIN Events AS e ON b.event_id = e.event_id
GROUP BY b.booking_id, p.package_name


SELECT b.clname AS client_name,c.event_name,e.package_name,a.status
FROM Bookings AS a
INNER JOIN Clients AS b ON a.client_id = b.client_id
INNER JOIN Events AS c ON a.event_id = c.event_id
INNER JOIN Packages AS e ON a.package_id = e.package_id;



Find all clients who haven’t booked any events yet.
👉 Use LEFT JOIN Clients–Bookings and filter NULL.
SELECT a.client_id, a.clname, b.booking_id
FROM Clients AS a
LEFT JOIN Bookings AS b ON a.client_id = b.client_id
WHERE b.booking_id not IS NULL

Find the top 3 most frequently booked packages.
👉 GROUP BY package_id ORDER BY COUNT(*) DESC LIMIT 3.
select count(package_id),package_name from Packages
group by package_name 
order by count(package_id) Desc 
limit 3


Show the total revenue earned from confirmed bookings.
👉 SUM(Packages.price) where Bookings.status = 'Confirmed'.
SELECT SUM(p.price) AS total_revenue
FROM Bookings AS b
inner join Packages AS p ON b.package_id = p.package_id
WHERE b.status = 'Confirmed';



Which photographer has covered the maximum number of events?
👉 GROUP BY photographer_id ORDER BY COUNT(*) DESC LIMIT 1.
select count(b.event_id),a.name from Photographers as a
inner join Events as b on b.photographer_id=a.photographer_id
group by a.photographer_id
order by a.name desc 
limit 1



List photographers who specialize in 'Wedding' but haven’t done any event yet.
👉 Filter specialty = 'Wedding' with NOT IN Events.photographer_id.
select a.photographer_id,a.name,a.specialty from Photographers as a
LEFT JOIN Events AS b ON a.photographer_id = b.photographer_id
WHERE a.specialty = 'Wedding'
  and b.event_id IS NULL;


Which clients have bookings that are still pending?
👉 Filter Bookings.status = 'Pending'.
select * from Bookings where status='pending'

Get the earliest event booked and its client details.
👉 MIN(event_date) with join to Clients.
SELECT 
    e.event_id,
    e.event_name,
    e.event_date,
    c.client_id,
    c.clname AS client_name,
    c.email,
    c.phone,
    c.address
FROM Events AS e
INNER JOIN Bookings AS b ON e.event_id = b.event_id
INNER JOIN Clients AS c ON b.client_id = c.client_id
WHERE e.event_date = (
    SELECT MIN(event_date) FROM Events
);


Get a list of events along with their assigned package price.
👉 Join Events, Bookings, Packages.
SELECT e.event_id,e.event_name,e.event_date,p.package_id,p.package_name,p.price AS package_price
FROM Events AS e
INNER JOIN Bookings AS b ON e.event_id = b.event_id
INNER JOIN Packages AS p ON b.package_id = p.package_id;

