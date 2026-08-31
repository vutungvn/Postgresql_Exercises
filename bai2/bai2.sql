-- 1. TẠO BẢNG MẪU
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL
);

CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    grade NUMERIC(4, 2)
);

-- 2. CHÈN DỮ LIỆU MẪU
INSERT INTO students (student_name) VALUES
('Nguyễn Văn A'),
('Trần Thị B'),
('Lê Văn C'),
('Phạm Thị D');

INSERT INTO enrollments (student_id, grade) VALUES
(1, 8.50), (1, 7.00), -- GPA Nguyễn Văn A = 7.75
(2, 9.50), (2, 9.00), -- GPA Trần Thị B = 9.25
(3, 6.00), (3, 6.50), -- GPA Lê Văn C = 6.25
(4, 8.50), (4, 9.00); -- GPA Phạm Thị D = 8.75
-- Điểm trung bình toàn trường = (8.5+7.0+9.5+9.0+6.0+6.5+8.5+9.0) / 8 = 8.00

-- 3. THỰC THI TRUY VẤN CTE
WITH OverallAverage AS (
    SELECT AVG(grade) AS school_avg_gpa
    FROM enrollments
),
StudentGPA AS (
    SELECT 
        s.student_id,
        s.student_name,
        AVG(e.grade) AS gpa
    FROM students s
    JOIN enrollments e ON s.student_id = e.student_id
    GROUP BY s.student_id, s.student_name
)
SELECT 
    sg.student_id AS "Mã sinh viên",
    sg.student_name AS "Họ và tên",
    ROUND(sg.gpa, 2) AS "Điểm GPA"
FROM StudentGPA sg, OverallAverage oa
WHERE sg.gpa > oa.school_avg_gpa
ORDER BY "Điểm GPA" DESC;