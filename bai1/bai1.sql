CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);

CREATE TABLE students (
  student_id SERIAL PRIMARY KEY,
  student_name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE
);

CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id) ON DELETE CASCADE,
    course_id INT REFERENCES courses(course_id) ON DELETE CASCADE,
    grade NUMERIC(4, 2) 
);

INSERT INTO courses (course_name) VALUES
('Lập trình PostgreSQL Nâng cao'),
('Lập trình Web với ReactJS'),
('Cấu trúc dữ liệu & Giải thuật'),
('An toàn thông tin');

INSERT INTO students (student_name, email) VALUES
('Nguyễn Văn A', 'a.nguyen@example.com'),
('Trần Thị B', 'b.tran@example.com'),
('Lê Văn C', 'c.le@example.com'),
('Phạm Thị D', 'd.pham@example.com');

INSERT INTO enrollments (student_id, course_id, grade) VALUES
(1, 1, 8.50), -- Nguyễn Văn A học PostgreSQL (8.5)
(2, 1, 9.00), -- Trần Thị B học PostgreSQL (9.0)
(3, 1, 7.50), -- Lê Văn C học PostgreSQL (7.5)
(1, 2, 6.50), -- Nguyễn Văn A học ReactJS (6.5)
(3, 2, 8.00), -- Lê Văn C học ReactJS (8.0)
(4, 2, 7.00), -- Phạm Thị D học ReactJS (7.0)
(2, 3, 9.50), -- Trần Thị B học Cấu trúc dữ liệu (9.5)
(4, 3, 9.00); -- Phạm Thị D học Cấu trúc dữ liệu (9.0)

SELECT 
    c.course_name AS "Tên khóa học",
    COUNT(DISTINCT e.student_id) AS "Số lượng sinh viên",
    ROUND(AVG(e.grade), 2) AS "Điểm trung bình"
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
JOIN students s ON e.student_id = s.student_id
GROUP BY c.course_id, c.course_name
ORDER BY "Điểm trung bình" DESC;

