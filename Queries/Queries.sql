-- Select the database
USE student_management_system;

-- Show all students
SELECT * FROM students;

-- Students scoring above 80
SELECT Student_Name, Marks
FROM students
WHERE Marks > 80;

-- Find the highest scorer
SELECT Student_Name, Marks
FROM students
WHERE Marks = (SELECT MAX(Marks) FROM students);

-- Find the second highest score
SELECT Student_Name, Marks
FROM students
WHERE Marks = (
    SELECT MAX(Marks)
    FROM students
    WHERE Marks < (SELECT MAX(Marks) FROM students)
);

-- Find the lowest scorer
SELECT Student_Name, Marks
FROM students
WHERE Marks = (SELECT MIN(Marks) FROM students);

-- Get the top 5 students
SELECT Student_Name, Course, Marks
FROM students
ORDER BY Marks DESC
LIMIT 5;

-- List students sorted by city (A to Z)
SELECT Student_Name, City
FROM students
ORDER BY City ASC;

-- List and count students in each city
SELECT City,
       GROUP_CONCAT(Student_Name) AS Students,
       COUNT(*) AS Total_Students
FROM students
GROUP BY City;

-- List and count students in each course
SELECT Course,
       GROUP_CONCAT(Student_Name) AS Students,
       COUNT(*) AS Total_Students
FROM students
GROUP BY Course;

-- Calculate overall average marks
SELECT ROUND(AVG(Marks), 2) AS Average_Marks
FROM students;

-- Calculate average marks per course
SELECT Course, ROUND(AVG(Marks), 2) AS Average_Marks
FROM students
GROUP BY Course;

-- Find the top scorer in each course
SELECT s.Course, s.Student_Name, s.Marks
FROM students AS s
WHERE s.Marks = (
    SELECT MAX(s2.Marks)
    FROM students AS s2
    WHERE s2.Course = s.Course
)
ORDER BY s.Course;

-- Count students scoring above 80
SELECT COUNT(*) AS Total_Students
FROM students
WHERE Marks > 80;

-- Find courses with more than 5 students
SELECT Course, COUNT(*) AS Total_Students
FROM students
GROUP BY Course
HAVING COUNT(*) > 5;

-- Count students by gender
SELECT Gender, COUNT(*) AS Total_Students
FROM students
GROUP BY Gender;

-- Find students with the same marks
SELECT Marks,
       GROUP_CONCAT(Student_Name) AS Students,
       COUNT(*) AS Total_Students
FROM students
GROUP BY Marks
HAVING COUNT(*) > 1;

-- Find students scoring above average
SELECT Student_Name, Course, Marks
FROM students
WHERE Marks > (SELECT AVG(Marks) FROM students);

-- Calculate pass percentage per course (passing marks: 40)
SELECT Course,
       COUNT(*) AS Total_Students,
       SUM(CASE WHEN Marks >= 40 THEN 1 ELSE 0 END) AS Passed_Students,
       ROUND(
           SUM(CASE WHEN Marks >= 40 THEN 1 ELSE 0 END)
           * 100.0 / COUNT(*), 2
       ) AS Pass_Percentage
FROM students
GROUP BY Course;

-- Update a student's marks (uncomment to run)
-- UPDATE students SET Marks = 99 WHERE Student_id = 1;

-- Delete a student record (uncomment to run)
-- DELETE FROM students WHERE Student_id = 5;
