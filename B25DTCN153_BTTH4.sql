CREATE DATABASE btth4_cntt6;
USE btth4_cntt6;

-- ý1. 
SELECT 
    s.id,
    s.full_name,
    s.date_of_birth,
    s.gender
FROM students s
WHERE s.date_of_birth > (
    SELECT date_of_birth
    FROM students
    WHERE id = 'SV001'
);

-- ý2.
SELECT 
    s.full_name,
    s.id,
    e.score
FROM enrollments e
INNER JOIN students s 
	ON e.student_id = s.id
INNER JOIN courses c 
	ON e.course_id = c.id
WHERE c.course_name = 'Tieng Anh Giao Tiep'
AND e.score = (
    SELECT MAX(en.score)
    FROM enrollments en
    INNER JOIN courses co 
		ON en.course_id = co.id
    WHERE co.course_name = 'Tieng Anh Giao Tiep'
);

-- ý3.
SELECT 
    s.id,
    s.full_name,
    s.date_of_birth,
    s.gender
FROM students s
WHERE NOT EXISTS (
    SELECT 1
    FROM enrollments e
    WHERE e.student_id = s.id
);

-- ý4.
-- Bước 1: Xóa đăng ký
DELETE FROM enrollments
WHERE course_id = (
    SELECT id 
    FROM courses 
    WHERE course_name = 'Triet hoc'
);
-- Bước 2: Xóa khóa học
DELETE FROM courses
WHERE course_name = 'Triet hoc'; 