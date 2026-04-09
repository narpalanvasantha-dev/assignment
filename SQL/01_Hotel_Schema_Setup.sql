USE hotel;

CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(50),
    phone_number VARCHAR(15),
    mail_id VARCHAR(50),
    billing_address VARCHAR(100)
);

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(50),
    item_rate DECIMAL(10,2)
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('21wrcxuy-67erfn', 'John Doe', '97XXXXXXXX', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('user-abc123', 'Jane Smith', '98YYYYYYYY', 'jane.smith@example.com', 'YY, Avenue Z, DEF City'),
('user-def456', 'Bob Johnson', '99ZZZZZZZZ', 'bob.johnson@example.com', 'ZZ, Road W, GHI City');

INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18.00),
('itm-a07vh-aer8', 'Mix Veg', 89.00),
('itm-w978-23u4', 'Chicken Curry', 150.00),
('itm-x123-y456', 'Coffee', 25.00),
('itm-z789-w012', 'Mineral Water', 10.00);

INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-q034-q4o', '2021-09-23 12:05:37', 'rm-some-room', '21wrcxuy-67erfn'),
('bk-abc789', '2021-11-15 10:00:00', 'rm-xyz123', 'user-abc123'),
('bk-def101', '2021-10-20 14:30:00', 'rm-pqr456', 'user-def456');

INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3.00),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1.00),
('134lr-oyfo8-3qk4', 'bk-q034-q4o', 'bl-34qhd-r7h8', '2021-09-23 12:05:37', 'itm-w978-23u4', 0.50),
('34qj-k3q4h-q34k', 'bk-abc789', 'bl-xyz999', '2021-11-15 11:00:00', 'itm-x123-y456', 2.00),
('id-567890', 'bk-def101', 'bl-pqr111', '2021-10-20 15:00:00', 'itm-z789-w012', 4.00),
('id-abcdef', 'bk-abc789', 'bl-xyz999', '2021-11-15 11:00:00', 'itm-a9e8-q8fu', 1.00);

