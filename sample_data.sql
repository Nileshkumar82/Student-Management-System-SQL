-- Fictional sample data for Student Management System
USE student_management;

INSERT INTO departments (department_name) VALUES
('Computer Science'),
('Information Technology'),
('Electronics');

INSERT INTO students
(full_name, email, date_of_birth, phone, department_id, admission_date)
VALUES
('Aarav Sharma', 'aarav.sharma@example.com', '2005-03-14', '9876500001', 1, '2023-08-01'),
('Isha Verma', 'isha.verma@example.com', '2004-11-22', '9876500002', 1, '2023-08-01'),
('Rohan Kumar', 'rohan.kumar@example.com', '2005-06-09', '9876500003', 2, '2023-08-02'),
('Meera Patel', 'meera.patel@example.com', '2004-09-17', '9876500004', 2, '2022-08-01'),
('Kabir Singh', 'kabir.singh@example.com', '2005-01-30', '9876500005', 3, '2023-08-03'),
('Ananya Das', 'ananya.das@example.com', '2004-12-05', '9876500006', 1, '2022-08-01');

INSERT INTO courses (course_code, course_name, credits, department_id) VALUES
('CS101', 'Database Management Systems', 4, 1),
('CS102', 'Data Structures', 4, 1),
('IT201', 'Computer Networks', 3, 2),
('IT202', 'Web Technologies', 3, 2),
('EC301', 'Digital Electronics', 4, 3);

INSERT INTO enrollments
(student_id, course_id, semester, academic_year, enrollment_date)
VALUES
(1, 1, 5, '2025-2026', '2025-08-05'),
(1, 2, 5, '2025-2026', '2025-08-05'),
(2, 1, 5, '2025-2026', '2025-08-05'),
(2, 2, 5, '2025-2026', '2025-08-05'),
(3, 3, 5, '2025-2026', '2025-08-06'),
(3, 4, 5, '2025-2026', '2025-08-06'),
(4, 3, 3, '2025-2026', '2025-08-06'),
(5, 5, 5, '2025-2026', '2025-08-07'),
(6, 1, 3, '2025-2026', '2025-08-07');

INSERT INTO assessments
(enrollment_id, assessment_name, max_marks, marks_obtained)
VALUES
(1, 'Midterm', 100, 86),
(1, 'Final', 100, 91),
(2, 'Midterm', 100, 78),
(2, 'Final', 100, 82),
(3, 'Midterm', 100, 92),
(3, 'Final', 100, 95),
(4, 'Midterm', 100, 88),
(4, 'Final', 100, 89),
(5, 'Midterm', 100, 73),
(5, 'Final', 100, 80),
(6, 'Midterm', 100, 90),
(6, 'Final', 100, 94),
(7, 'Midterm', 100, 84),
(7, 'Final', 100, 87),
(8, 'Midterm', 100, 76),
(8, 'Final', 100, 81),
(9, 'Midterm', 100, 89),
(9, 'Final', 100, 93);
