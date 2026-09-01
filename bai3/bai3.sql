-- Bước 0: Chuẩn bị bảng và dữ liệu mẫu thử nghiệm
DROP TABLE IF EXISTS enrollments;

CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    grade NUMERIC(4, 2) CHECK (grade >= 0 AND grade <= 10) -- Ràng buộc điểm từ 0 đến 10
);

INSERT INTO enrollments (student_id, course_name, grade) VALUES 
(1, 'Lập trình Python', 8.50);

-- Kiểm tra dữ liệu TRƯỚC TRANSACTION
SELECT * FROM enrollments;

------------------------------------------------------------------
-- BÀI TẬP TRANSACTION & SAVEPOINT
------------------------------------------------------------------
BEGIN;

-- 1. Xóa đăng ký khóa học cũ (Lập trình Python)
DELETE FROM enrollments 
WHERE student_id = 1 AND course_name = 'Lập trình Python';

-- 2. Đặt điểm khôi phục Savepoint
SAVEPOINT sp_before_insert;

-- 3. Cố tình vi phạm constraint khi INSERT (cho grade = 15.00 > 10)
INSERT INTO enrollments (student_id, course_name, grade) 
VALUES (1, 'Cơ sở dữ liệu', 15.00); 
-- -> PostgreSQL sẽ báo lỗi: new row for relation "enrollments" violates check constraint

-- 4. Khôi phục về thời điểm trước khi INSERT bị lỗi
ROLLBACK TO SAVEPOINT sp_before_insert;

-- 5. Hủy toàn bộ giao dịch để sinh viên giữ nguyên đăng ký khóa học cũ
ROLLBACK;

------------------------------------------------------------------
-- Kiểm tra dữ liệu SAU TRANSACTION
SELECT * FROM enrollments;