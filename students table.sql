CREATE DATABASE IF NOT EXISTS college;
USE college;

DROP TABLE IF EXISTS students;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    marks INT
);
INSERT INTO students (id, name, age, department, marks) VALUES
(1, 'Alice', 20, 'Science', 85),
(2, 'Bob', 22, 'Arts', 78),
(3, 'Charlie', 21, 'Science', 92),
(4, 'David', 23, 'Commerce', 67),
(5, 'Eva', 19, 'Arts', 88),
(6, 'Frank', 20, 'Commerce', 74),
(7, 'Grace', 22, 'Science', 90),
(8, 'Hannah', 21, 'Arts', 80);

SELECT * FROM students;
SELECT name, marks FROM students;
SELECT * FROM students
WHERE marks > 80;
SELECT * FROM students
WHERE department = 'Arts' AND marks < 85;
SELECT * FROM students
WHERE department IN ('Science', 'Commerce');
SELECT * FROM students
WHERE name LIKE 'A%';

SELECT * FROM students
WHERE age BETWEEN 20 AND 22;
SELECT * FROM students
ORDER BY marks DESC;

SELECT * FROM students
ORDER BY marks DESC
LIMIT 3;

SELECT name AS Student_Name, department AS Dept, marks AS Score FROM students;

SELECT DISTINCT department FROM students;
