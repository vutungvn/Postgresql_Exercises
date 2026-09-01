-- Dọn dẹp bảng cũ nếu có
DROP TABLE IF EXISTS students CASCADE;

-- Tạo bảng sinh viên
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100),
    email VARCHAR(100)
);

-- Sinh tự động 100,000 dòng dữ liệu mẫu
INSERT INTO students (student_name, email)
SELECT 
    'Student ' || i,
    'test.student' || i || '@example.com'
FROM generate_series(1, 100000) AS i;

------------------------------------------------------------------
-- 1. Kiểm tra khi CHƯA CÓ INDEX
------------------------------------------------------------------
EXPLAIN ANALYZE 
SELECT * FROM students 
WHERE email = 'test.student50000@example.com';

------------------------------------------------------------------
-- 2. Tạo Unique Index
------------------------------------------------------------------
CREATE UNIQUE INDEX idx_students_email ON students(email);

------------------------------------------------------------------
-- 3. Kiểm tra SAU KHI CÓ INDEX
------------------------------------------------------------------
EXPLAIN ANALYZE 
SELECT * FROM students 
WHERE email = 'test.student50000@example.com';

