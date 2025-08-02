create database movierental_db;
use movierental_db;


CREATE TABLE genres (
    genre_id INT PRIMARY KEY,
    genre_name VARCHAR(50)
);


INSERT INTO genres (genre_id, genre_name) VALUES
(1, 'Action'),
(2, 'Comedy'),
(3, 'Drama');


CREATE TABLE movies (
    movie_id INT PRIMARY KEY,
    title VARCHAR(200),
    release_year INT,
    genre_id INT,
    rental_price DECIMAL(10, 2),
    purchase_price DECIMAL(10, 2),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);


INSERT INTO movies (movie_id, title, release_year, genre_id, rental_price, purchase_price) VALUES
(101, 'The Dark Knight Rises', 2012, 1, 3.99, 19.99),
(102, 'The Hangover', 2009, 2, 2.99, 14.99),
(103, 'The Shawshank Redemption', 1994, 3, 4.99, 24.99),
(104, 'The Matrix', 1999, 1, 3.99, 19.99),
(105, 'Step Brothers', 2008, 2, 2.99, 14.99),
(106, 'Forrest Gump', 1994, 3, 4.99, 24.99),
(107, 'Rush Hour', 1998, 1, 2.99, 12.99),
(108, 'The Dark Knight', 2008, 1, 3.99, 19.99);



CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100) UNIQUE
);


INSERT INTO customers (customer_id, customer_name, email) VALUES
(201, 'Alice Smith', 'alice@example.com'),
(202, 'Bob Johnson', 'bob@example.com');


CREATE TABLE rentals (
    rental_id INT PRIMARY KEY,
    customer_id INT,
    movie_id INT,
    rental_date DATE,
    return_date DATE,
    due_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);


INSERT INTO rentals (rental_id, customer_id, movie_id, rental_date, return_date, due_date) VALUES
(301, 201, 101, '2025-07-28', '2025-08-01', '2025-07-31'), 
(302, 202, 102, '2025-07-29', '2025-08-01', '2025-08-01'), 
(303, 201, 103, '2025-08-01', NULL, '2025-08-04'), 
(304, 201, 101, '2025-07-20', '2025-07-23', '2025-07-23'),
(305, 202, 107, '2025-07-25', '2025-07-27', '2025-07-28'),
(306, 202, 101, '2025-07-28', '2025-08-01', '2025-07-31'),
(307, 201, 108, '2025-07-29', '2025-08-01', '2025-08-01');


CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    customer_id INT,
    movie_id INT,
    purchase_date DATE,
    amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);


INSERT INTO purchases (purchase_id, customer_id, movie_id, purchase_date, amount) VALUES
(401, 201, 104, '2025-07-25', 19.99),
(402, 202, 105, '2025-07-28', 14.99);


SELECT
    genre_name,
    title,
    rental_count
FROM (
    SELECT
        g.genre_name,
        m.title,
        COUNT(r.rental_id) AS rental_count,
        ROW_NUMBER() OVER(PARTITION BY g.genre_name ORDER BY COUNT(r.rental_id) DESC) AS rn
    FROM rentals r
    JOIN movies m ON r.movie_id = m.movie_id
    JOIN genres g ON m.genre_id = g.genre_id
    GROUP BY g.genre_name, m.title
) AS ranked_movies
WHERE rn <= 3
ORDER BY genre_name, rental_count DESC;


SELECT title, release_year
FROM movies
WHERE title LIKE '%Dark%';


SELECT
    g.genre_name,
    SUM(m.rental_price) AS total_rental_revenue
FROM rentals r
JOIN movies m ON r.movie_id = m.movie_id
JOIN genres g ON m.genre_id = g.genre_id
GROUP BY g.genre_name
ORDER BY total_rental_revenue DESC;


SELECT
    r.rental_id,
    c.customer_name,
    m.title AS movie_title,
    r.rental_date,
    r.due_date
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id
WHERE r.return_date IS NULL;


SELECT
    r.rental_id,
    c.customer_name,
    m.title AS movie_title,
    r.rental_date,
    r.return_date,
    CASE
        WHEN r.return_date IS NULL THEN 'Unreturned'
        WHEN r.return_date > r.due_date THEN 'Late'
        ELSE 'On-time'
    END AS rental_status
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id
ORDER BY rental_status DESC;




SELECT
    r.rental_id AS transaction_id,
    c.customer_name,
    m.title AS movie_title,
    r.rental_date AS transaction_date,
    m.rental_price AS amount,
    'Rental' AS transaction_type
FROM rentals r
JOIN customers c ON r.customer_id = c.customer_id
JOIN movies m ON r.movie_id = m.movie_id

UNION ALL

SELECT
    p.purchase_id AS transaction_id,
    c.customer_name,
    m.title AS movie_title,
    p.purchase_date AS transaction_date,
    p.amount,
    'Purchase' AS transaction_type
FROM purchases p
JOIN customers c ON p.customer_id = c.customer_id
JOIN movies m ON p.movie_id = m.movie_id
ORDER BY transaction_date DESC;



SELECT
    c.customer_name,
    c.email,
    m.title AS movie_title,
    r.rental_date,
    r.return_date
FROM customers c
JOIN rentals r ON c.customer_id = r.customer_id
JOIN movies m ON r.movie_id = m.movie_id
WHERE c.customer_name = 'Alice Smith'
ORDER BY r.rental_date DESC;


