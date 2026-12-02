-- Run after the sample data is loaded. Restore it before running the API.
USE university_db;

UPDATE lecturer
SET email = 'perera.new@uni.lk'
WHERE email = 'perera@uni.lk';
SELECT c.code, l.name AS lecturer, l.email
FROM course c JOIN lecturer l ON l.id = c.lecturer_id
WHERE l.email = 'perera.new@uni.lk'
ORDER BY c.code;
UPDATE lecturer SET email = 'perera@uni.lk' WHERE email = 'perera.new@uni.lk';

INSERT INTO course (code, title, credits, lecturer_id)
SELECT 'CS301', 'Software Engineering', 3, id
FROM lecturer WHERE email = 'fernando@uni.lk';
SELECT c.code, c.title, COUNT(e.id) AS enrollments
FROM course c LEFT JOIN enrollment e ON e.course_id = c.id
WHERE c.code = 'CS301'
GROUP BY c.code, c.title;
DELETE FROM course WHERE code = 'CS301';

DELETE e FROM enrollment e
JOIN student s ON s.id = e.student_id
JOIN course c ON c.id = e.course_id
WHERE s.student_code = 'S004' AND c.code = 'CS201';
SELECT c.code, c.title, l.name AS lecturer, d.name AS department,
       COUNT(e.id) AS enrollments
FROM course c
JOIN lecturer l ON l.id = c.lecturer_id
JOIN department d ON d.id = l.department_id
LEFT JOIN enrollment e ON e.course_id = c.id
WHERE c.code = 'CS201'
GROUP BY c.code, c.title, l.name, d.name;
INSERT INTO enrollment (student_id, course_id, grade)
SELECT s.id, c.id, 'A'
FROM student s CROSS JOIN course c
WHERE s.student_code = 'S004' AND c.code = 'CS201';
