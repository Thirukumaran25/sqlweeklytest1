create database onlinecourse_db;
use onlinecourse_db;


CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    email VARCHAR(100) UNIQUE
);



INSERT INTO students (student_id, student_name, email) VALUES
(101, 'Alice Smith', 'alice@example.com'),
(102, 'Bob Johnson', 'bob@example.com'),
(103, 'Charlie Davis', 'charlie@example.com'),
(104, 'Diana Evans', 'diana@example.com');



CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    instructor VARCHAR(100)
);


INSERT INTO courses (course_id, course_name, instructor) VALUES
(201, 'Introduction to SQL', 'Dr. Adams'),
(202, 'Advanced Python', 'Dr. Baker'),
(203, 'Data Structures', 'Dr. Carter');


CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date) VALUES
(301, 101, 201, '2025-07-01'),
(302, 102, 201, '2025-07-02'),
(303, 103, 201, '2025-07-03'),
(304, 101, 202, '2025-07-05'),
(305, 102, 202, '2025-07-06'),
(306, 104, 203, '2025-07-07');


CREATE TABLE grades (
    grade_id INT PRIMARY KEY,
    enrollment_id INT,
    score INT,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);


INSERT INTO grades (grade_id, enrollment_id, score) VALUES
(401, 301, 95),
(402, 302, 88),
(403, 303, 72),
(404, 304, 91),
(405, 305, 82),
(406, 306, 85);


SELECT
    s.student_name,
    s.email,
    c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Introduction to SQL'
ORDER BY s.student_name;


SELECT
    s.student_name,
    c.course_name,
    g.score
FROM students s
INNER JOIN enrollments e ON s.student_id = e.student_id
INNER JOIN courses c ON e.course_id = c.course_id
INNER JOIN grades g ON e.enrollment_id = g.enrollment_id
ORDER BY c.course_name, s.student_name;


SELECT
    s.student_name,
    c.course_name,
    g.score,
    CASE
        WHEN g.score >= 90 THEN 'A'
        WHEN g.score >= 80 THEN 'B'
        WHEN g.score >= 70 THEN 'C'
        ELSE 'Fail'
    END AS grade_category
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
ORDER BY s.student_name;


SELECT
    c.course_name,
    AVG(g.score) AS average_score
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_name
ORDER BY average_score DESC;


SELECT
    c.course_name,
    COUNT(e.student_id) AS student_count
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id) > 2
ORDER BY student_count DESC;


SELECT DISTINCT
    s.student_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name IN ('Introduction to SQL', 'Advanced Python')
ORDER BY s.student_name;


SELECT
    c.course_name,
    s.student_name,
    g.score
FROM grades g
JOIN enrollments e ON g.enrollment_id = e.enrollment_id
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE g.score = (
    SELECT MAX(g2.score)
    FROM grades g2
    JOIN enrollments e2 ON g2.enrollment_id = e2.enrollment_id
    WHERE e2.course_id = e.course_id
)
ORDER BY c.course_name, g.score DESC;


