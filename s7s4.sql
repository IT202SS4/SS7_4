CREATE DATABASE BlackFridayDB;
USE BlackFridayDB;

CREATE TABLE IF NOT EXISTS Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    price DECIMAL(12,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT
);

INSERT INTO Courses (title, price) VALUES
('Python co ban', 299000),
('Web Development', 499000),
('Data Science', 799000),
('Machine Learning', 999000),
('UI/UX Design', 399000),
('DevOps co ban', 599000);

INSERT INTO Enrollments (course_id) VALUES
(1), (2), (3), (NULL), (NULL);

SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id FROM Enrollments WHERE course_id IS NOT NULL
);

SELECT * FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 FROM Enrollments e
    WHERE e.course_id = c.id
);