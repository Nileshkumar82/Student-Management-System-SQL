-- Student Management System
-- MySQL 8.0+
-- Creates a normalized database for students, departments, courses,
-- enrollments, and assessment results.

CREATE DATABASE IF NOT EXISTS student_management;
USE student_management;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    date_of_birth DATE,
    phone VARCHAR(20),
    department_id INT NOT NULL,
    admission_date DATE NOT NULL,
    CONSTRAINT fk_students_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(120) NOT NULL,
    credits TINYINT UNSIGNED NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT chk_course_credits CHECK (credits BETWEEN 1 AND 6),
    CONSTRAINT fk_courses_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    semester TINYINT UNSIGNED NOT NULL,
    academic_year VARCHAR(9) NOT NULL,
    enrollment_date DATE NOT NULL,
    CONSTRAINT chk_semester CHECK (semester BETWEEN 1 AND 8),
    CONSTRAINT uq_student_course_term
        UNIQUE (student_id, course_id, semester, academic_year),
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE assessments (
    assessment_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT NOT NULL,
    assessment_name VARCHAR(80) NOT NULL,
    max_marks DECIMAL(5,2) NOT NULL DEFAULT 100,
    marks_obtained DECIMAL(5,2) NOT NULL,
    CONSTRAINT chk_max_marks CHECK (max_marks > 0),
    CONSTRAINT chk_marks
        CHECK (marks_obtained >= 0 AND marks_obtained <= max_marks),
    CONSTRAINT fk_assessments_enrollment
        FOREIGN KEY (enrollment_id) REFERENCES enrollments(enrollment_id)
);

CREATE INDEX idx_students_department ON students(department_id);
CREATE INDEX idx_courses_department ON courses(department_id);
CREATE INDEX idx_enrollments_student ON enrollments(student_id);
CREATE INDEX idx_enrollments_course ON enrollments(course_id);
