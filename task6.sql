create database restaurantorder_db;
use restaurantorder_db;


CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    price DECIMAL(10, 2)
);


INSERT INTO menu_items (item_id, item_name, price) VALUES
(101, 'Margherita Pizza', 12.50),
(102, 'Pepperoni Pizza', 14.00),
(103, 'Caesar Salad', 8.00),
(104, 'Chicken Alfredo Pasta', 16.50),
(105, 'Veggie Supreme Pizza', 15.00);



CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(100),
    job_title VARCHAR(50)
);


INSERT INTO staff (staff_id, staff_name, job_title) VALUES
(201, 'David Lee', 'Waiter'),
(202, 'Maria Garcia', 'Waiter'),
(203, 'James Chen', 'Chef');



CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    registration_date DATE
);


INSERT INTO customers (customer_id, customer_name, registration_date) VALUES
(301, 'Alice Smith', '2023-01-10'),
(302, 'Bob Johnson', '2024-07-20'),
(303, 'Charlie Brown', '2024-08-01');



CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    staff_id INT,
    order_date DATE,
    amount DECIMAL(10, 2),
    order_type VARCHAR(20), -- 'Dine-in' or 'Delivery'
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (staff_id) REFERENCES staff(staff_id)
);


INSERT INTO orders (order_id, customer_id, staff_id, order_date, amount, order_type) VALUES
(401, 301, 201, '2024-08-01', 26.50, 'Dine-in'),
(402, 302, 202, '2024-08-01', 14.00, 'Delivery'),
(403, 301, 201, '2024-08-02', 30.00, 'Dine-in'),
(404, 303, 201, '2024-08-02', 15.00, 'Dine-in'),
(405, 301, 202, '2024-08-02', 16.50, 'Delivery'),
(406, 301, 201, '2024-08-02', 8.00, 'Dine-in'),
(407, 301, 202, '2024-08-02', 12.50, 'Dine-in');


CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);


INSERT INTO order_items (order_item_id, order_id, item_id, quantity) VALUES
(501, 401, 101, 1),
(502, 401, 103, 1),
(503, 402, 102, 1),
(504, 403, 105, 2),
(505, 404, 105, 1),
(506, 405, 104, 1),
(507, 406, 103, 1),
(508, 407, 101, 1);


SELECT
    o.order_id,
    c.customer_name,
    s.staff_name AS waiter_name,
    o.order_date,
    o.amount,
    o.order_type
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id
INNER JOIN staff s ON o.staff_id = s.staff_id
ORDER BY o.order_date DESC, o.order_id;



SELECT
    item_name,
    price
FROM menu_items
WHERE item_name LIKE '%Pizza%';


SELECT
    s.staff_name,
    s.job_title,
    COUNT(o.order_id) AS total_orders_handled
FROM staff s
JOIN orders o ON s.staff_id = o.staff_id
GROUP BY s.staff_name, s.job_title
ORDER BY total_orders_handled DESC;


SELECT
    o.order_id,
    c.customer_name,
    o.amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.amount DESC, c.customer_name ASC;


SELECT
    customer_name,
    registration_date,
    CASE
        WHEN registration_date >= DATE_SUB('2024-08-02', INTERVAL 1 YEAR) THEN 'New Customer'
        ELSE 'Returning Customer'
    END AS customer_category
FROM customers
ORDER BY registration_date DESC;


SELECT
    customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING COUNT(order_id) > 5
);



SELECT
    order_id,
    customer_id,
    order_date,
    amount,
    'Dine-in' AS order_type
FROM orders
WHERE order_type = 'Dine-in'

UNION

SELECT
    order_id,
    customer_id,
  order_date,
    amount,
    'Delivery' AS order_type
FROM orders
WHERE order_type = 'Delivery'
ORDER BY order_date DESC;


