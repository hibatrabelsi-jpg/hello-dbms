-- Job 3 — Create the `students` table, then filter and sort it
USE hello_dbms;

-- Create the table (start from scratch each time the file runs)
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    age        INT,
    grade      VARCHAR(2)
);

-- Fill the table with the 6 students from the subject
INSERT INTO students (student_id, first_name, last_name, age, grade) VALUES
    (1, 'Alice',   'Johnson',  22, 'A+'),
    (2, 'Bob',     'Smith',    20, 'B'),
    (3, 'Charlie', 'Williams', 21, 'C'),
    (4, 'David',   'Brown',    23, 'B+'),
    (5, 'Eva',     'Davis',    19, 'A'),
    (6, 'Frank',   'Jones',    22, 'C+');

-- Q1: display all columns of the students table
SELECT *
FROM students;

-- Q2: students strictly older than 20
SELECT *
FROM students
WHERE age > 20;

-- Q3a: students sorted by grade (ascending)
SELECT *
FROM students
ORDER BY grade ASC;

-- Q3b: students sorted by grade (descending)
SELECT *
FROM students
ORDER BY grade DESC;

-- Q3c (bonus): real grade ranking, from best to worst
SELECT *
FROM students
ORDER BY FIELD(grade, 'C', 'C+', 'B', 'B+', 'A', 'A+') DESC;