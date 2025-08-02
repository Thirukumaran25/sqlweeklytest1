create database onlinebookstore_db;
use onlinebookstore_db;


CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    author_name VARCHAR(100)
);


INSERT INTO authors (author_id, author_name) VALUES
(1, 'Jane Austen'),
(2, 'George Orwell'),
(3, 'J.K. Rowling');


CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author_id INT,
    genre VARCHAR(50),
    price DECIMAL(10, 2),
    book_type VARCHAR(20), 
    FOREIGN KEY (author_id) REFERENCES authors(author_id)
);


INSERT INTO books (book_id, title, author_id, genre, price, book_type) VALUES
(101, 'Pride and Prejudice', 1, 'Classic Fiction', 15.00, 'Physical'),
(102, '1984', 2, 'Dystopian Fiction', 12.50, 'Physical'),
(103, 'Harry Potter and the Philosopher''s Stone', 3, 'Fantasy', 20.00, 'Physical'),
(104, 'Animal Farm', 2, 'Dystopian Fiction', 10.00, 'eBook'),
(105, 'Emma', 1, 'Classic Fiction', 14.00, 'eBook'),
(106, 'The Hobbit', 3, 'Fantasy', 18.00, 'Physical'), 
(107, 'Sense and Sensibility', 1, 'Classic Fiction', 13.00, 'eBook');



CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);


INSERT INTO customers (customer_id, customer_name) VALUES
(201, 'Alice Smith'),
(202, 'Bob Johnson'),
(203, 'Charlie Brown');


CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    book_id INT,
    order_date DATE,
    quantity INT,
    sale_price DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (book_id) REFERENCES books(book_id)
);


INSERT INTO orders (order_id, customer_id, book_id, order_date, quantity, sale_price) VALUES
(301, 201, 101, '2025-07-15', 2, 30.00), 
(302, 202, 102, '2025-07-20', 1, 12.50), 
(303, 201, 103, '2025-07-22', 1, 20.00), 
(304, 203, 104, '2025-07-25', 5, 50.00), 
(305, 202, 101, '2025-08-01', 1, 15.00), 
(306, 201, 102, '2025-08-05', 2, 25.00); 


SELECT title, genre
FROM books
WHERE genre = 'Classic Fiction';


SELECT
    a.author_name,
    SUM(o.sale_price) AS total_sales,
    AVG(o.sale_price) AS average_sale_amount
FROM orders o
JOIN books b ON o.book_id = b.book_id
JOIN authors a ON b.author_id = a.author_id
GROUP BY a.author_name
ORDER BY total_sales DESC;


SELECT DISTINCT b.title
FROM orders o
JOIN books b ON o.book_id = b.book_id;


SELECT
    order_id,
    order_date,
    quantity,
    sale_price
FROM orders
WHERE order_date BETWEEN '2025-07-20' AND '2025-08-01'
ORDER BY order_date;


SELECT
    title,
    author_id
FROM books
WHERE book_id NOT IN (
    SELECT DISTINCT book_id
    FROM orders
);


SELECT
    b.title,
    SUM(o.sale_price) AS total_revenue,
    CASE
        WHEN SUM(o.sale_price) >= 50 THEN 'High Performance'
        WHEN SUM(o.sale_price) >= 25 THEN 'Medium Performance'
        ELSE 'Low Performance'
    END AS sales_performance
FROM books b
JOIN orders o ON b.book_id = o.book_id
GROUP BY b.title
ORDER BY total_revenue DESC;


SELECT
    b.title,
    a.author_name,
    SUM(o.sale_price) AS total_revenue
FROM orders o
JOIN books b ON o.book_id = b.book_id
JOIN authors a ON b.author_id = a.author_id
GROUP BY b.title, a.author_name
ORDER BY total_revenue DESC, a.author_name ASC;


SELECT
    title,
    author_id,
    'Physical Book' AS book_category
FROM books
WHERE book_type = 'Physical'

UNION

SELECT
    title,
    author_id,
    'eBook' AS book_category
FROM books
WHERE book_type = 'eBook'
ORDER BY title;


