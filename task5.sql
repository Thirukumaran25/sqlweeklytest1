create database employee_perform_db;
use employee_perform_db;


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);


INSERT INTO departments (department_id, department_name) VALUES
(1, 'Sales'),
(2, 'Engineering'),
(3, 'HR');


CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department_id INT,
    manager_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);


INSERT INTO employees (employee_id, employee_name, department_id, manager_id) VALUES
(101, 'Michael Scott', 1, NULL),
(102, 'Dwight Schrute', 1, 101),
(103, 'Jim Halpert', 1, 101),
(104, 'Pam Beesly', 2, 102), 
(105, 'Angela Martin', 2, 102),
(106, 'Kevin Malone', 3, 101);


CREATE TABLE reviews (
    review_id INT PRIMARY KEY,
    employee_id INT,
    review_date DATE,
    review_score INT, 
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


INSERT INTO reviews (review_id, employee_id, review_date, review_score) VALUES
(501, 102, '2025-07-01', 5),
(502, 103, '2025-07-15', 4),
(503, 104, '2025-07-20', 3),
(504, 105, '2025-07-25', 5),
(505, 102, '2024-07-01', 4),
(506, 103, '2024-07-15', 3),
(507, 106, '2025-07-28', 4);


SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id
ORDER BY e.employee_name;


SELECT
    e.employee_name,
    r.review_date,
    r.review_score,
    ROW_NUMBER() OVER(PARTITION BY e.employee_name ORDER BY r.review_date DESC) AS review_rank
FROM reviews r
JOIN employees e ON r.employee_id = e.employee_id
ORDER BY e.employee_name, r.review_date DESC;


SELECT
    d.department_name,
    AVG(r.review_score) AS average_review_score
FROM departments d
JOIN employees e ON d.department_id = e.department_id
JOIN reviews r ON e.employee_id = r.employee_id
GROUP BY d.department_name
ORDER BY average_review_score DESC;


SELECT
    e.employee_name,
    r.review_date,
    r.review_score,
    CASE
        WHEN r.review_score = 5 THEN 'Excellent'
        WHEN r.review_score = 4 THEN 'Good'
        WHEN r.review_score = 3 THEN 'Average'
        ELSE 'Needs Improvement'
    END AS rating_category
FROM reviews r
JOIN employees e ON r.employee_id = e.employee_id
ORDER BY e.employee_name;


SELECT
    e.employee_name,
    r.review_date,
    r.review_score
FROM employees e
JOIN reviews r ON e.employee_id = r.employee_id
WHERE r.review_score IS NOT NULL
ORDER BY e.employee_name;


SELECT
    e.employee_name,
    d.department_name,
    (
        SELECT r.review_score
        FROM reviews r
        WHERE r.employee_id = e.employee_id
        ORDER BY r.review_date DESC
        LIMIT 1
    ) AS latest_review_score
FROM employees e
JOIN departments d ON e.department_id = d.department_id
ORDER BY e.employee_name;



SELECT
    e.employee_name,
    d.department_name,
    r.review_score,
    r.review_date
FROM reviews r
JOIN employees e ON r.employee_id = e.employee_id
JOIN departments d ON e.department_id = d.department_id
ORDER BY r.review_score DESC, d.department_name ASC;



