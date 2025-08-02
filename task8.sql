create database universitycourse_db;
use universitycourse_db;


CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);


INSERT INTO departments (department_id, department_name) VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics');


CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    major_department_id INT,
    FOREIGN KEY (major_department_id) REFERENCES departments(department_id)
);


INSERT INTO students (student_id, student_name, major_department_id) VALUES
(101, 'Alice Johnson', 1),
(102, 'Bob Williams', 1),
(103, 'Charlie Davis', 2),
(104, 'Diana Evans', 2),
(105, 'Peter Jones', 3),
(106, 'Sarah Lee', 1);


CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_code VARCHAR(10),
    course_name VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);



INSERT INTO courses (course_id, course_code, course_name, department_id) VALUES
(201, 'CS101', 'Introduction to Python', 1),
(202, 'CS102', 'Data Structures', 1),
(203, 'MA201', 'Linear Algebra', 2),
(204, 'PH301', 'Quantum Mechanics', 3),
(205, 'CS103', 'Database Systems (SQL)', 1);



CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    grade_score INT, -- 0-100 scale
    status VARCHAR(20), -- 'Enrolled', 'Dropped'
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);



INSERT INTO enrollments (enrollment_id, student_id, course_id, grade_score, status) VALUES
(301, 101, 201, 85, 'Enrolled'), 
(302, 102, 201, 92, 'Enrolled'), 
(303, 103, 203, 78, 'Enrolled'), 
(304, 101, 205, 90, 'Enrolled'), 
(305, 102, 205, 88, 'Enrolled'), 
(306, 104, 201, 65, 'Dropped'),  
(307, 104, 202, 45, 'Enrolled');


SELECT
    c.course_name,
    c.course_code,
    COUNT(e.student_id) AS total_enrollments
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name, c.course_code
ORDER BY total_enrollments DESC;


SELECT
    dropout_summary.course_name,
    dropout_summary.dropout_percentage
FROM (
    SELECT
        c.course_name,
        SUM(CASE WHEN e.status = 'Dropped' THEN 1 ELSE 0 END) * 100.0 / COUNT(e.student_id) AS dropout_percentage
    FROM courses c
    JOIN enrollments e ON c.course_id = e.course_id
    GROUP BY c.course_name
) AS dropout_summary
WHERE
    dropout_summary.dropout_percentage = (
        SELECT MAX(dropout_percentage)
        FROM (
            SELECT
                SUM(CASE WHEN status = 'Dropped' THEN 1 ELSE 0 END) * 100.0 / COUNT(student_id) AS dropout_percentage
            FROM enrollments
            GROUP BY course_id
        ) AS max_dropout
    );
    
    
    
SELECT
    s.student_name,
    s.student_id
FROM students s
LEFT JOIN enrollments e ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;


SELECT
    s.student_name,
    c.course_name,
    e.grade_score,
    CASE
        WHEN e.grade_score >= 70 THEN 'Pass'
        ELSE 'Fail'
    END AS final_grade_status
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
ORDER BY s.student_name, c.course_name;


SELECT
    s.student_name,
    c.course_name
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_code IN ('CS101', 'CS103')
ORDER BY s.student_name, c.course_code;


SELECT DISTINCT s1.student_name
FROM students s1
JOIN enrollments e1 ON s1.student_id = e1.student_id
JOIN courses c1 ON e1.course_id = c1.course_id
WHERE c1.course_name = 'Introduction to Python' AND e1.status = 'Enrolled'
  AND s1.student_id IN (
      SELECT s2.student_id
      FROM students s2
      JOIN enrollments e2 ON s2.student_id = e2.student_id
      JOIN courses c2 ON e2.course_id = c2.course_id
      WHERE c2.course_name = 'Database Systems (SQL)' AND e2.status = 'Enrolled'
  )
ORDER BY s1.student_name;





