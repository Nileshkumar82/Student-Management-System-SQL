-- Query collection: Student Management System
USE student_management;

-- 1. View all students with their department.
SELECT s.student_id, s.full_name, s.email, d.department_name
FROM students AS s
JOIN departments AS d ON d.department_id = s.department_id
ORDER BY s.full_name;

-- 2. Count students in each department, including empty departments.
SELECT d.department_name, COUNT(s.student_id) AS student_count
FROM departments AS d
LEFT JOIN students AS s ON s.department_id = d.department_id
GROUP BY d.department_id, d.department_name
ORDER BY student_count DESC;

-- 3. List each student's enrolled courses and semester.
SELECT s.full_name, c.course_code, c.course_name,
       e.semester, e.academic_year
FROM enrollments AS e
JOIN students AS s ON s.student_id = e.student_id
JOIN courses AS c ON c.course_id = e.course_id
ORDER BY s.full_name, c.course_code;

-- 4. Calculate average marks for each course.
SELECT c.course_name, ROUND(AVG(a.marks_obtained), 2) AS average_marks
FROM assessments AS a
JOIN enrollments AS e ON e.enrollment_id = a.enrollment_id
JOIN courses AS c ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY average_marks DESC;

-- 5. Find students scoring above the overall assessment average.
SELECT DISTINCT s.student_id, s.full_name
FROM students AS s
JOIN enrollments AS e ON e.student_id = s.student_id
JOIN assessments AS a ON a.enrollment_id = e.enrollment_id
WHERE a.marks_obtained > (SELECT AVG(marks_obtained) FROM assessments)
ORDER BY s.full_name;

-- 6. Show students who are not enrolled in any course.
SELECT s.student_id, s.full_name
FROM students AS s
LEFT JOIN enrollments AS e ON e.student_id = s.student_id
WHERE e.enrollment_id IS NULL;

-- 7. Show total courses taken by each student.
SELECT s.full_name, COUNT(e.course_id) AS total_courses
FROM students AS s
LEFT JOIN enrollments AS e ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name
ORDER BY total_courses DESC, s.full_name;

-- 8. Rank students by average marks using a window function.
SELECT student_name, average_marks,
       DENSE_RANK() OVER (ORDER BY average_marks DESC) AS class_rank
FROM (
    SELECT s.student_id, s.full_name AS student_name,
           ROUND(AVG(a.marks_obtained), 2) AS average_marks
    FROM students AS s
    JOIN enrollments AS e ON e.student_id = s.student_id
    JOIN assessments AS a ON a.enrollment_id = e.enrollment_id
    GROUP BY s.student_id, s.full_name
) AS student_averages;

-- 9. Create a reusable view for student course performance.
CREATE OR REPLACE VIEW student_course_performance AS
SELECT s.student_id, s.full_name, c.course_code, c.course_name,
       ROUND(AVG(a.marks_obtained), 2) AS average_marks
FROM students AS s
JOIN enrollments AS e ON e.student_id = s.student_id
JOIN courses AS c ON c.course_id = e.course_id
JOIN assessments AS a ON a.enrollment_id = e.enrollment_id
GROUP BY s.student_id, s.full_name, c.course_id, c.course_code, c.course_name;

SELECT * FROM student_course_performance
ORDER BY full_name, course_code;

-- 10. Example CRUD operations. Uncomment and run individually to modify data.
-- INSERT INTO students
-- (full_name, email, department_id, admission_date)
-- VALUES ('Test Student', 'test.student@example.com', 1, CURRENT_DATE());

-- UPDATE students
-- SET phone = '9876500099'
-- WHERE email = 'test.student@example.com';

-- DELETE FROM students
-- WHERE email = 'test.student@example.com';
