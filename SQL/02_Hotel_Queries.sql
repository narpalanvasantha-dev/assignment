USE hotel;

-- Q1: For every user in the system, get the user_id and last booked room_no
SELECT u.user_id, b.room_no
FROM users u
JOIN bookings b ON u.user_id = b.user_id
WHERE b.booking_date = (
    SELECT MAX(booking_date)
    FROM bookings
    WHERE user_id = u.user_id
);

-- Q2: Get booking_id and total billing amount of every booking created in November, 2021
SELECT b.booking_id, SUM(bc.item_quantity * i.item_rate) AS total_amount
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(b.booking_date) = 2021 AND MONTH(b.booking_date) = 11
GROUP BY b.booking_id;

-- Q3: Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT bc.bill_id, SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE YEAR(bc.bill_date) = 2021 AND MONTH(bc.bill_date) = 10
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

-- Q4: Determine the most ordered and least ordered item of each month of year 2021
WITH monthly_orders AS (
    SELECT MONTH(bc.bill_date) AS month, bc.item_id, SUM(bc.item_quantity) AS total_quantity
    FROM booking_commercials bc
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, bc.item_id
),
ranked AS (
    SELECT month, item_id, total_quantity,
           RANK() OVER (PARTITION BY month ORDER BY total_quantity DESC) AS rnk_desc,
           RANK() OVER (PARTITION BY month ORDER BY total_quantity ASC) AS rnk_asc
    FROM monthly_orders
)
SELECT month, item_id AS most_ordered_item, total_quantity AS most_quantity
FROM ranked
WHERE rnk_desc = 1
UNION ALL
SELECT month, item_id AS least_ordered_item, total_quantity AS least_quantity
FROM ranked
WHERE rnk_asc = 1;

-- Q5: Find the customers with the second highest bill value of each month of year 2021
WITH user_bills AS (
    SELECT MONTH(bc.bill_date) AS month, b.user_id, SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN bookings b ON bc.booking_id = b.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY month, b.user_id
),
ranked AS (
    SELECT month, user_id, total_bill,
           RANK() OVER (PARTITION BY month ORDER BY total_bill DESC) AS rnk
    FROM user_bills
)
SELECT month, user_id, total_bill
FROM ranked
WHERE rnk = 2;
