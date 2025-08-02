create database onlinegadget_db;
use onlinegadget_db;



CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);


INSERT INTO categories (category_id, category_name) VALUES
(1, 'Laptops'),
(2, 'Smartphones'),
(3, 'Accessories'),
(4, 'Audio');



CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    price DECIMAL(10, 2),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);



INSERT INTO products (product_id, product_name, category_id, price) VALUES
(101, 'MacBook Air M2', 1, 1199.00),
(102, 'iPhone 15 Pro', 2, 999.00),
(103, 'USB-C Hub', 3, 49.00),
(104, 'AirPods Pro', 4, 249.00),
(105, 'Laptop Stand', 3, 29.00),
(106, 'Samsung Galaxy S24', 2, 899.00);



CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    total_spent DECIMAL(10, 2)
);


INSERT INTO customers (customer_id, customer_name, city, total_spent) VALUES
(201, 'Alice Smith', 'Chennai', 2500.00),
(202, 'Bob Johnson', 'Bangalore', 850.00),
(203, 'Charlie Davis', 'Chennai', 500.00),
(204, 'Diana Evans', 'Mumbai', 150.00);



CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_value DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


INSERT INTO orders (order_id, customer_id, order_date, order_value) VALUES
(301, 201, '2025-07-28', 1199.00),
(302, 202, '2025-07-29', 999.00),
(303, 203, '2025-07-30', 29.00),
(304, 201, '2025-07-31', 249.00),
(305, 204, '2025-08-01', 49.00);


CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


INSERT INTO order_items (item_id, order_id, product_id, quantity) VALUES
(401, 301, 101, 1),
(402, 302, 102, 1),
(403, 303, 105, 1),
(404, 304, 104, 1),
(405, 305, 103, 1);


SELECT DISTINCT city
FROM customers
ORDER BY city;


SELECT
    order_id,
    customer_id,
    order_value
FROM orders
WHERE order_value BETWEEN 500.00 AND 1500.00
ORDER BY order_value DESC;


SELECT
    customer_name
FROM customers
WHERE customer_id NOT IN (
    SELECT o.customer_id
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    JOIN categories c ON p.category_id = c.category_id
    WHERE c.category_name = 'Accessories'
);


SELECT
    MAX(order_value) AS highest_order_value,
    MIN(order_value) AS lowest_order_value
FROM orders;


SELECT
    p.product_name,
    c.category_name,
    p.price
FROM products p
JOIN categories c ON p.category_id = c.category_id
ORDER BY c.category_name, p.product_name;


SELECT
    p.product_name,
    COUNT(oi.product_id) AS total_purchases
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_purchases DESC;


SELECT
    customer_name,
    total_spent,
    CASE
        WHEN total_spent >= 1000.00 THEN 'VIP Customer'
        ELSE 'Regular Customer'
    END AS customer_status
FROM customers
ORDER BY total_spent DESC;



