-- Dọn dẹp và tạo bảng test
DROP TABLE IF EXISTS students CASCADE;

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

INSERT INTO students (student_name) VALUES
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C');

-- 1. Thêm cột JSONB
ALTER TABLE students 
ADD COLUMN extra_info JSONB;

-- 2. Thêm dữ liệu JSONB
UPDATE students 
SET extra_info = '{"skills": ["Giao tiếp", "Làm việc nhóm"], "toeic": 750}'::jsonb
WHERE student_id = 1;

UPDATE students 
SET extra_info = '{"skills": ["Thuyết trình", "Quản lý thời gian"], "toeic": 650}'::jsonb
WHERE student_id = 2;

UPDATE students 
SET extra_info = '{"skills": ["Giải quyết vấn đề"], "toeic": 820}'::jsonb
WHERE student_id = 3;

-- 3. Truy vấn lấy sinh viên có TOEIC >= 700
SELECT 
    student_id AS "Mã sinh viên",
    student_name AS "Họ và tên",
    extra_info->'skills' AS "Kỹ năng mềm",
    (extra_info->>'toeic')::INT AS "Điểm TOEIC"
FROM students
WHERE (extra_info->>'toeic')::INT >= 700;