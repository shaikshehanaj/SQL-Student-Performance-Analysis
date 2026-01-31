-- Create Database
CREATE DATABASE student_analysis;
USE student_analysis;

-- Create Students Table
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    class VARCHAR(10)
);

-- Create Subjects Table
CREATE TABLE subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(30)
);

-- Create Marks Table
CREATE TABLE marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

-- Insert Students
INSERT INTO students VALUES
(1, 'Rahul', '10A'),
(2, 'Anita', '10A'),
(3, 'Kiran', '10B');

-- Insert Subjects
INSERT INTO subjects VALUES
(101, 'Maths'),
(102, 'Science'),
(103, 'English');

-- Insert Marks
INSERT INTO marks VALUES
(1, 1, 101, 85),
(2, 1, 102, 78),
(3, 1, 103, 88),
(4, 2, 101, 92),
(5, 2, 102, 81),
(6, 2, 103, 90),
(7, 3, 101, 70),
(8, 3, 102, 65),
(9, 3, 103, 72);

-- 1. Student Marks with Subject (JOIN)
SELECT s.student_name, sub.subject_name, m.marks
FROM marks m
JOIN students s ON m.student_id = s.student_id
JOIN subjects sub ON m.subject_id = sub.subject_id;

-- 2. Average Marks per Student
SELECT s.student_name, AVG(m.marks) AS average_marks
FROM marks m
JOIN students s ON m.student_id = s.student_id
GROUP BY s.student_name;

-- 3. Subject-wise Average Marks
SELECT sub.subject_name, AVG(m.marks) AS avg_marks
FROM marks m
JOIN subjects sub ON m.subject_id = sub.subject_id
GROUP BY sub.subject_name;

-- 4. Top Performing Student
SELECT s.student_name, AVG(m.marks) AS avg_marks
FROM marks m
JOIN students s ON m.student_id = s.student_id
GROUP BY s.student_name
ORDER BY avg_marks DESC
LIMIT 1;

-- 5. Students with Average Marks > 80
SELECT s.student_name, AVG(m.marks) AS avg_marks
FROM marks m
JOIN students s ON m.student_id = s.student_id
GROUP BY s.student_name
HAVING AVG(m.marks) > 80;

-- 6. Subquery Example
SELECT student_name
FROM students
WHERE student_id IN (
    SELECT student_id
    FROM marks
    GROUP BY student_id
    HAVING AVG(marks) > 80
);




