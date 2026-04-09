USE clinic;

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(50),
    mobile VARCHAR(15)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(100),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'XYZ clinic', 'lorem', 'ipsum', 'dolor'),
('cnc-0200002', 'ABC clinic', 'sit', 'amet', 'consectetur'),
('cnc-0300003', 'DEF clinic', 'adipiscing', 'elit', 'sed'),
('cnc-0400004', 'GHI clinic', 'do', 'eiusmod', 'tempor');

INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Jon Doe', '97XXXXXXXX'),
('user-123456', 'Jane Smith', '98YYYYYYYY'),
('user-789012', 'Bob Johnson', '99ZZZZZZZZ'),
('user-345678', 'Alice Brown', '96WWWWWWWW');

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999.00, '2021-09-23 12:03:22', 'sodat'),
('ord-00200-00200', 'user-123456', 'cnc-0200002', 15000.00, '2021-10-15 14:00:00', 'online'),
('ord-00300-00300', 'user-789012', 'cnc-0300003', 30000.00, '2021-11-20 16:30:00', 'walkin'),
('ord-00400-00400', 'user-345678', 'cnc-0100001', 12000.00, '2021-09-25 10:00:00', 'sodat'),
('ord-00500-00500', 'bk-09f3e-95hj', 'cnc-0400004', 18000.00, '2021-12-10 11:15:00', 'online');

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557.00, '2021-09-23 07:36:48'),
('exp-0200-00200', 'cnc-0200002', 'medical equipment', 1200.00, '2021-10-15 08:00:00'),
('exp-0300-00300', 'cnc-0300003', 'staff salaries', 5000.00, '2021-11-20 09:00:00'),
('exp-0400-00400', 'cnc-0100001', 'utilities', 800.00, '2021-09-25 10:00:00'),
('exp-0500-00500', 'cnc-0400004', 'rent', 3000.00, '2021-12-10 12:00:00');
