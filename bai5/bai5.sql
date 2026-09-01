-- Dọn dẹp và tạo lại bảng test
DROP TABLE IF EXISTS enrollments CASCADE;
DROP TABLE IF EXISTS students CASCADE;

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL -- 101: CNTT, 102: Kinh tế
);

CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    grade NUMERIC(4, 2)
);

-- Chèn dữ liệu sinh viên thuộc các phòng ban khác nhau
INSERT INTO students (student_name, dept_id) VALUES
('Nguyễn Văn A', 101),
('Trần Thị B', 101),
('Lê Văn C', 101),
('Phạm Thị D', 102),
('Hoàng Văn E', 102);

-- Chèn điểm số
INSERT INTO enrollments (student_id, grade) VALUES
(1, 8.50), (1, 9.00), -- SV A (Khoa 101): GPA = 8.75
(2, 9.50), (2, 9.50), -- SV B (Khoa 101): GPA = 9.50
(3, 8.50), (3, 9.00), -- SV C (Khoa 101): GPA = 8.75 (Bằng điểm SV A)
(4, 7.50), (4, 8.00), -- SV D (Khoa 102): GPA = 7.75
(5, 9.00), (5, 9.20); -- SV E (Khoa 102): GPA = 9.10

-- Thực thi câu truy vấn xếp hạng
SELECT 
    s.student_id AS "Mã sinh viên",
    s.student_name AS "Họ và tên",
    s.dept_id AS "Mã phòng ban",
    ROUND(AVG(e.grade), 2) AS "GPA",
    DENSE_RANK() OVER (
        PARTITION BY s.dept_id 
        ORDER BY AVG(e.grade) DESC
    ) AS "Thứ hạng"
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name, s.dept_id
ORDER BY s.dept_id ASC, "Thứ hạng" ASC;