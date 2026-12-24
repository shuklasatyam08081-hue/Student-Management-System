CREATE DATABASE IF NOT EXISTS student_management_system;

USE student_management_system;

CREATE TABLE students (
    Student_id INT AUTO_INCREMENT PRIMARY KEY,
    Student_name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Age INT NOT NULL,
    Gender ENUM('Male', 'Female', 'Other'),
    Course VARCHAR(100),
    Marks DECIMAL(5,2),
    City VARCHAR(100),
    Admission_Date DATE
);