-- Run each statement separately. The eight invalid statements should fail.
USE university_db;

-- 1. Unknown column.
INSERT INTO student (student_code, full_name, email, phone)
VALUES ('S010', 'Test One', 'test1@example.com', '0771234567');

-- 2. Required column omitted.
INSERT INTO student (student_code, full_name) VALUES ('S011', 'Test Two');

-- 3. Incorrect type.
INSERT INTO course (code, title, credits, lecturer_id)
VALUES ('CS301', 'Test Course', 'three', 1);

-- 4. Duplicate unique value.
INSERT INTO student (student_code, full_name, email)
VALUES ('S001', 'Test Three', 'test3@example.com');

-- 5. Value longer than VARCHAR(10).
INSERT INTO department (code, name) VALUES ('D0000000001', 'Too Long Code');

-- 6. Foreign key points to a missing row.
INSERT INTO enrollment (student_id, course_id, grade) VALUES (1, 999, 'A');

-- 7. Parent row is still referenced.
DELETE FROM department WHERE code = 'D01';

-- 8. Credits fail the CHECK constraint.
INSERT INTO course (code, title, credits, lecturer_id) VALUES ('CS302', 'Test Course', 10, 1);

-- Add a column deliberately, inspect, and restore the original schema.
ALTER TABLE student ADD COLUMN phone VARCHAR(15);
DESCRIBE student;
SELECT * FROM student;
ALTER TABLE student DROP COLUMN phone;
