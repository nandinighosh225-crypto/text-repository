-- ===========================================
-- DATABASE: Course Registration System
-- ===========================================

-- Create database
CREATE DATABASE IF NOT EXISTS course_registration;
USE course_registration;

-- ===========================================
-- TABLE: courses
-- ===========================================
CREATE TABLE IF NOT EXISTS courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    duration VARCHAR(50) NOT NULL,
    fee DECIMAL(10,2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ===========================================
-- TABLE: registrations
-- ===========================================
CREATE TABLE IF NOT EXISTS registrations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    student_email VARCHAR(100) NOT NULL,
    course_id INT NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

-- ===========================================
-- SAMPLE DATA: courses
-- ===========================================
INSERT INTO courses (name, duration, fee) VALUES
('Web Development', '6 Months', 150.00),
('Data Science', '6 Months', 200.00),
('Machine Learning', '1 Year', 550.00),
('App Development', '6 Months', 250.00),
('Cyber Security', '1 Year', 450.00),
('Graphics Design', '6 Months', 150.00);
