-- Create Database
CREATE DATABASE movie_bookings_system;


CREATE TABLE users (
    userid INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL
);
GO


CREATE TABLE movies (
    movieid INT IDENTITY(1,1) PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    release_date DATE,
    duration VARCHAR(20)
);




CREATE TABLE theaters (
    theaterid INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(150) NOT NULL
);




CREATE TABLE shows (
    showid INT IDENTITY(1,1) PRIMARY KEY,
    movieid INT NOT NULL,
    theaterid INT NOT NULL,
    show_time DATETIME,
    show_date DATE,
    available_seats TEXT,
    FOREIGN KEY (movieid) REFERENCES movies(movieid),
    FOREIGN KEY (theaterid) REFERENCES theaters(theaterid)
);




CREATE TABLE bookings (
    bookingid INT IDENTITY(1,1) PRIMARY KEY,
    userid INT NOT NULL,
    showid INT NOT NULL,
    booking_date DATETIME NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    booking_status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY (userid) REFERENCES users(userid),
    FOREIGN KEY (showid) REFERENCES shows(showid)
);



CREATE TABLE booked_seats (
    id INT IDENTITY(1,1) PRIMARY KEY,
    booking_id INT NOT NULL,
    show_id INT NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES bookings(bookingid),
    FOREIGN KEY (show_id) REFERENCES shows(showid)
);



CREATE TABLE payments (
    paymentid INT IDENTITY(1,1) PRIMARY KEY,
    bookingid INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(20) NOT NULL,
    payment_date DATETIME NOT NULL,
    FOREIGN KEY (bookingid) REFERENCES bookings(bookingid)
);




CREATE TABLE seat (
    seatid INT IDENTITY(1,1) PRIMARY KEY,
    theatreid INT NOT NULL,
    seatnumber VARCHAR(10) NOT NULL,
    FOREIGN KEY (theatreid) REFERENCES theaters(theaterid)
);




INSERT INTO users (name, email, password, phone) VALUES 
('John Doe', 'john@example.com', 'password123', '1234567890'),
('Jane Smith', 'jane@example.com', 'password123', '0987654321');


INSERT INTO movies (title, release_date, duration) VALUES 
('Avatar: The Way of Water', '2022-12-16', '192 mins'),
('Oppenheimer', '2023-07-21', '180 mins'),
('Barbie', '2023-07-21', '114 mins'),
('The Batman', '2022-03-04', '176 mins');


INSERT INTO theaters (name, location) VALUES 
('PVR: Forum Mall', 'Koramangala, Bangalore'),
('INOX: Central', 'MG Road, Bangalore'),
('Cinepolis: Royal', 'Whitefield, Bangalore');


INSERT INTO seat (theatreid, seatnumber) VALUES 
(1, 'A1'), (1, 'A2'), (1, 'A3'), (1, 'A4'), (1, 'A5'), (1, 'A6'), (1, 'A7'), (1, 'A8'),
(1, 'B1'), (1, 'B2'), (1, 'B3'), (1, 'B4'), (1, 'B5'), (1, 'B6'), (1, 'B7'), (1, 'B8'),
(1, 'C1'), (1, 'C2'), (1, 'C3'), (1, 'C4'), (1, 'C5'), (1, 'C6'), (1, 'C7'), (1, 'C8'),
(2, 'A1'), (2, 'A2'), (2, 'A3'), (2, 'A4'), (2, 'A5'), (2, 'A6'), (2, 'A7'), (2, 'A8'),
(2, 'B1'), (2, 'B2'), (2, 'B3'), (2, 'B4'), (2, 'B5'), (2, 'B6'), (2, 'B7'), (2, 'B8'),
(3, 'A1'), (3, 'A2'), (3, 'A3'), (3, 'A4'), (3, 'A5'), (3, 'A6'), (3, 'A7'), (3, 'A8'),
(3, 'B1'), (3, 'B2'), (3, 'B3'), (3, 'B4'), (3, 'B5'), (3, 'B6'), (3, 'B7'), (3, 'B8');



INSERT INTO shows (movieid, theaterid, show_time, show_date) VALUES 
(1, 1, '2024-03-20 10:30:00', '2024-03-20'),
(1, 1, '2024-03-20 14:15:00', '2024-03-20'),
(1, 1, '2024-03-20 18:00:00', '2024-03-20'),
(2, 2, '2024-03-20 11:00:00', '2024-03-20'),
(2, 2, '2024-03-20 15:30:00', '2024-03-20'),
(3, 3, '2024-03-20 12:00:00', '2024-03-20');


USE movie_booking_system;



CREATE TABLE admin (
    adminid INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL
);


INSERT INTO admin (name, email, password) VALUES 
('Admin ', 'admin@gmail.com', 'admin123');


