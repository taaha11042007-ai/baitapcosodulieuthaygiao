CREATE DATABASE training_center;

USE training_center;


CREATE TABLE students (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);


CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    tuition_fee DECIMAL(10,2)
);


CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score FLOAT,

    FOREIGN KEY(student_id)
    REFERENCES students(student_id),

    FOREIGN KEY(course_id)
    REFERENCES courses(course_id)
);


INSERT INTO students VALUES
(1,'Nguyen Van An','Nam',20),
(2,'Tran Thi Binh','Nu',21),
(3,'Le Van Cuong','Nam',22),
(4,'Pham Thi Dung','Nu',19),
(5,'Hoang Van Em','Nam',23),
(6,'Do Thi Hoa','Nu',20),
(7,'Nguyen Van Khang','Nam',21),
(8,'Vo Thi Lan','Nu',22),
(9,'Bui Minh Nam','Nam',19),
(10,'Tran Van Phuc','Nam',24);



INSERT INTO courses VALUES
(1,'Java',5000000),
(2,'Python',4500000),
(3,'MySQL',3000000),
(4,'ReactJS',6000000),
(5,'Testing',3500000);



INSERT INTO enrollments VALUES
(1,1,1,'2026-01-01',8.5),
(2,1,2,'2026-01-02',9),
(3,2,1,'2026-01-03',7),
(4,2,3,'2026-01-04',8),
(5,3,1,'2026-01-05',6),
(6,3,4,'2026-01-06',9.5),
(7,4,2,'2026-01-07',8),
(8,5,5,'2026-01-08',7.5),
(9,5,1,'2026-01-09',9),
(10,6,3,'2026-01-10',8.8),
(11,7,4,'2026-01-11',9),
(12,8,2,'2026-01-12',6.5),
(13,9,5,'2026-01-13',7),
(14,10,1,'2026-01-14',8),
(15,10,2,'2026-01-15',9);


SELECT *
FROM students;


SELECT 
full_name AS 'Tên sinh viên',
age AS 'Tuổi'
FROM students;


UPDATE students
SET age = 25
WHERE student_id = 1;


DELETE FROM enrollments
WHERE enrollment_id = 15;


SELECT COUNT(*) AS total_student
FROM students;


SELECT
MAX(score) AS max_score,
MIN(score) AS min_score,
AVG(score) AS avg_score
FROM enrollments;


SELECT SUM(tuition_fee)
FROM courses;


SELECT
course_name,
COUNT(student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY course_name;


SELECT
course_name,
AVG(score) AS avg_score
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY course_name;


SELECT
course_name,
COUNT(student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY course_name
HAVING COUNT(student_id)>2;


SELECT
full_name,
score
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
WHERE score =
(
SELECT MAX(score)
FROM enrollments
);


SELECT
full_name,
score
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
WHERE score =
(
SELECT MIN(score)
FROM enrollments
);


SELECT
full_name,
score
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
WHERE score >
(
SELECT AVG(score)
FROM enrollments
);


SELECT *
FROM courses
WHERE tuition_fee =
(
SELECT MAX(tuition_fee)
FROM courses
);


SELECT
s.full_name,
c.course_name,
e.score
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
JOIN courses c
ON e.course_id=c.course_id;


SELECT
s.full_name,
c.course_name,
e.enroll_date
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
JOIN courses c
ON e.course_id=c.course_id;


SELECT
course_name,
COUNT(student_id)
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY course_name;


SELECT
course_name,
AVG(score)
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY course_name;


SELECT
course_name,
COUNT(student_id) AS total
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY course_name
ORDER BY total DESC
LIMIT 1;


SELECT
full_name,
COUNT(course_id) AS total_course
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
GROUP BY full_name
ORDER BY total_course DESC
LIMIT 1;


SELECT
s.full_name,
c.course_name,
e.score
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
JOIN courses c
ON e.course_id=c.course_id
WHERE e.score >
(
SELECT AVG(e2.score)
FROM enrollments e2
WHERE e2.course_id=e.course_id
);