-- Practical 2: Database creation

DROP DATABASE IF EXISTS StudentInfoSystem;
GO

CREATE DATABASE StudentInfoSystem;
GO

USE StudentInfoSystem;
GO


-- Tables

-- 1. Department
CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(100) NOT NULL,
    HOD VARCHAR(100) NOT NULL
);
GO

-- 2. Students
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    DeptID INT NOT NULL,
    CONSTRAINT FK_Student_Dept FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);
GO

-- 3. Faculty
CREATE TABLE Faculty (
    FacultyID INT PRIMARY KEY,
    FacultyName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15),
    DeptID INT NOT NULL,
    CONSTRAINT FK_Faculty_Dept FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);
GO

-- 4. Courses
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    CreditHours INT NOT NULL CHECK (CreditHours BETWEEN 1 AND 6),
    FacultyID INT NOT NULL,
    DeptID INT NOT NULL,
    CONSTRAINT FK_Course_Faculty FOREIGN KEY (FacultyID) REFERENCES Faculty(FacultyID),
    CONSTRAINT FK_Course_Dept FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);
GO

-- 5. Enrollment
CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    Semester VARCHAR(20) NOT NULL,
    Grade INT CHECK (Grade BETWEEN 0 AND 100),
    CONSTRAINT FK_Enroll_Student FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT FK_Enroll_Course FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    CONSTRAINT UQ_Enrollment UNIQUE (StudentID, CourseID, Semester)
);
GO

-- 6. Feedback
CREATE TABLE Feedback (
    FeedbackID INT PRIMARY KEY,
    StudentID INT NOT NULL,
    FacultyID INT NOT NULL,
    CourseID INT NOT NULL,
    Rating INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comments VARCHAR(300),
    FeedbackDate DATE NOT NULL,
    CONSTRAINT FK_Feedback_Student FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    CONSTRAINT FK_Feedback_Faculty FOREIGN KEY (FacultyID) REFERENCES Faculty(FacultyID),
    CONSTRAINT FK_Feedback_Course FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
GO

-- 7. Admin (standalone, no FK)
CREATE TABLE Admin (
    AdminID INT PRIMARY KEY,
    AdminName VARCHAR(100) NOT NULL
);
GO

-- Insert data

-- Department (4 rows)
INSERT INTO Department (DeptID, DeptName, HOD) VALUES
(1, 'Computer Science', 'Dr. Michael Reed'),
(2, 'Information Technology', 'Prof. Sarah Bennett'),
(3, 'Software Engineering', 'Dr. James Cole'),
(4, 'Cyber Security', 'Prof. Laura Chen');
GO

-- Faculty (6 rows)
INSERT INTO Faculty (FacultyID, FacultyName, Email, Phone, DeptID) VALUES
(1, 'David Lee', 'david@college.edu', '9841000001', 2),
(2, 'Karen Smith', 'karen@college.edu', '9841000002', 1),
(3, 'Robert Young', 'robert@college.edu', '9841000003', 3),
(4, 'Maria Gonzalez', 'maria@college.edu', '9841000004', 4),
(5, 'Peter Brown', 'peter@college.edu', '9841000005', 1),
(6, 'Linda Davis', 'linda@college.edu', '9841000006', 2);
GO

-- Courses (7 rows)
INSERT INTO Courses (CourseID, CourseName, CreditHours, FacultyID, DeptID) VALUES
(1, 'DBMS', 3, 2, 1),
(2, 'Networking', 4, 1, 2),
(3, 'Python Programming', 3, 2, 1),
(4, 'Web Development', 3, 5, 1),
(5, 'Software Testing', 3, 3, 3),
(6, 'Ethical Hacking', 4, 4, 4),
(7, 'Data Structures', 3, 6, 2);
GO

-- Students (15 rows)
INSERT INTO Students (StudentID, StudentName, DeptID) VALUES
(101, 'Emily Clark', 1),
(102, 'Jason Wright', 1),
(103, 'Sophie Miller', 2),
(104, 'Daniel Evans', 1),
(105, 'Grace Walker', 2),
(106, 'Ethan Hall', 3),
(107, 'Olivia Scott', 3),
(108, 'Noah Adams', 4),
(109, 'Mia Baker', 4),
(110, 'Liam Cooper', 2),
(111, 'Ava Bell', 1),
(112, 'Lucas Reed', 3),
(113, 'Chloe Ward', 4),
(114, 'Mason Grey', 1),
(115, 'Ella Foster', 2);
GO

-- Enrollment (20 rows)
INSERT INTO Enrollment (EnrollmentID, StudentID, CourseID, Semester, Grade) VALUES
(1, 101, 1, 'Autumn', 85),
(2, 101, 2, 'Autumn', 80),
(3, 102, 1, 'Autumn', 75),
(4, 103, 2, 'Autumn', 88),
(5, 104, 3, 'Autumn', 90),
(6, 104, 4, 'Autumn', 82),
(7, 105, 2, 'Autumn', 78),
(8, 106, 5, 'Autumn', 91),
(9, 107, 5, 'Autumn', 70),
(10, 108, 6, 'Autumn', 95),
(11, 109, 6, 'Autumn', 60),
(12, 110, 7, 'Autumn', 85),
(13, 111, 1, 'Autumn', 92),
(14, 111, 3, 'Autumn', 88),
(15, 112, 5, 'Autumn', 77),
(16, 113, 6, 'Autumn', 83),
(17, 114, 4, 'Autumn', 89),
(18, 114, 1, 'Autumn', 91),
(19, 115, 7, 'Autumn', 65),
(20, 103, 7, 'Autumn', 72);
GO

-- Feedback (12 rows)
INSERT INTO Feedback (FeedbackID, StudentID, FacultyID, CourseID, Rating, Comments, FeedbackDate) VALUES
(1, 101, 2, 1, 5, 'Excellent Teaching', '2025-12-25'),
(2, 101, 1, 2, 4, 'Very Good', '2025-12-25'),
(3, 102, 2, 1, 4, 'Good Explanation', '2025-12-25'),
(4, 104, 2, 3, 5, 'Excellent Course', '2025-12-25'),
(5, 104, 5, 4, 4, 'Well Organized', '2025-12-25'),
(6, 106, 3, 5, 5, 'Very Helpful', '2025-12-25'),
(7, 108, 4, 6, 4, 'Informative', '2025-12-25'),
(8, 110, 6, 7, 3, 'Average', '2025-12-25'),
(9, 111, 2, 1, 5, 'Best Faculty', '2025-12-25'),
(10, 112, 3, 5, 4, 'Good', '2025-12-25'),
(11, 114, 5, 4, 5, 'Excellent', '2025-12-25'),
(12, 115, 6, 7, 3, 'Okay', '2025-12-25');
GO

-- Admin (2 rows)
INSERT INTO Admin (AdminID, AdminName) VALUES
(1, 'System Administrator'),
(2, 'Assistant Administrator');
GO

-- Verify
SELECT * FROM Department;
SELECT * FROM Students;
SELECT * FROM Faculty;
SELECT * FROM Courses;
SELECT * FROM Enrollment;
SELECT * FROM Feedback;
SELECT * FROM Admin;
GO


-- Practical 3: CRUD operations and queries

-- Insert
INSERT INTO Students (StudentID, StudentName, DeptID)
VALUES (116, 'Ryan Foster', 2);
GO

INSERT INTO Courses (CourseID, CourseName, CreditHours, FacultyID, DeptID)
VALUES (8, 'Database Administration', 3, 2, 1);
GO

SELECT * FROM Students WHERE StudentID = 116;
SELECT * FROM Courses WHERE CourseID = 8;
GO

-- Update
UPDATE Students
SET StudentName = 'Ryan T. Foster'
WHERE StudentID = 116;
GO

UPDATE Students
SET DeptID = 3
WHERE StudentID = 105;
GO

UPDATE Courses
SET CreditHours = 4
WHERE CourseID = 1;
GO

SELECT * FROM Students WHERE StudentID IN (105, 116);
SELECT * FROM Courses WHERE CourseID = 1;
GO

-- Delete
DELETE FROM Feedback WHERE StudentID = 116;
DELETE FROM Enrollment WHERE StudentID = 116;
DELETE FROM Students WHERE StudentID = 116;
GO

DELETE FROM Feedback WHERE CourseID = 8;
DELETE FROM Enrollment WHERE CourseID = 8;
DELETE FROM Courses WHERE CourseID = 8;
GO

SELECT * FROM Students WHERE StudentID = 116;
SELECT * FROM Courses WHERE CourseID = 8;
GO

-- Retrieve with joins
SELECT s.StudentID, s.StudentName, d.DeptName, c.CourseName, e.Semester, e.Grade
FROM Students s
JOIN Department d ON s.DeptID = d.DeptID
JOIN Enrollment e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
ORDER BY s.StudentID;
GO

SELECT s.StudentName, c.CourseName, f.FacultyName
FROM Students s
JOIN Enrollment e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
JOIN Faculty f ON c.FacultyID = f.FacultyID
ORDER BY s.StudentName;
GO

-- Search: LIKE, BETWEEN, IN
SELECT * FROM Students WHERE StudentName LIKE 'S%';
GO

SELECT * FROM Students WHERE StudentName LIKE '%a%a%';
GO

SELECT StudentID, CourseID, Grade
FROM Enrollment
WHERE Grade BETWEEN 80 AND 90;
GO

SELECT * FROM Students WHERE DeptID IN (1, 4);
GO

SELECT * FROM Courses WHERE FacultyID IN (2, 5, 6);
GO


-- Practical 4: Relational algebra and transactions

-- Part A: Relational algebra

-- 1. SELECT -- Grade > 90 in Enrollment
SELECT * FROM Enrollment WHERE Grade > 90;
GO

-- 2. PROJECT -- StudentName, DeptID from Students
SELECT StudentName, DeptID
FROM Students;
GO

-- 3. JOIN -- Students, Enrollment, Courses
SELECT s.StudentName, c.CourseName, e.Grade
FROM Students s
JOIN Enrollment e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID;
GO

-- 4. UNION -- CS students UNION students who scored above 90
SELECT StudentID FROM Students WHERE DeptID = 1
UNION
SELECT StudentID FROM Enrollment WHERE Grade > 90;
GO

-- 5. INTERSECT -- students in Course 1 AND also in Course 3
SELECT StudentID FROM Enrollment WHERE CourseID = 1
INTERSECT
SELECT StudentID FROM Enrollment WHERE CourseID = 3;
GO

-- Part B: Transactions

-- Test case 1: commit
BEGIN TRANSACTION;

INSERT INTO Feedback (FeedbackID, StudentID, FacultyID, CourseID, Rating, Comments, FeedbackDate)
VALUES (13, 102, 5, 4, 5, 'Great teaching style', '2026-01-10');

COMMIT;

SELECT * FROM Feedback WHERE FeedbackID = 13;
GO

-- Test case 2: rollback
BEGIN TRANSACTION;

SELECT Grade FROM Enrollment WHERE EnrollmentID = 1;   -- shows 85

UPDATE Enrollment
SET Grade = 0
WHERE EnrollmentID = 1;

ROLLBACK;

SELECT Grade FROM Enrollment WHERE EnrollmentID = 1;   -- still 85
GO

-- Test case 3: try/catch with automatic rollback on FK violation
BEGIN TRANSACTION;

BEGIN TRY
    INSERT INTO Students (StudentID, StudentName, DeptID)
    VALUES (117, 'Test Student', 99);   -- DeptID 99 does not exist -> FK violation

    COMMIT;
    PRINT 'Transaction committed successfully.';
END TRY
BEGIN CATCH
    ROLLBACK;
    PRINT 'Transaction rolled back due to error: ' + ERROR_MESSAGE();
END CATCH
GO

SELECT * FROM Students WHERE StudentID = 117;
GO

-- Practical 5: Database operations
-- Run this after the tables above already exist and are populated

USE StudentInfoSystem;
GO


-- SQL joins

-- Inner join: student details with enrolled courses
SELECT s.StudentName, c.CourseName, e.Semester, e.Grade
FROM Students s
INNER JOIN Enrollment e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID
ORDER BY s.StudentName;
GO

-- Left join: students not enrolled in any course
SELECT s.StudentID, s.StudentName
FROM Students s
LEFT JOIN Enrollment e ON s.StudentID = e.StudentID
WHERE e.EnrollmentID IS NULL;
GO

-- Right join: same result, written the other way
SELECT s.StudentID, s.StudentName
FROM Enrollment e
RIGHT JOIN Students s ON s.StudentID = e.StudentID
WHERE e.EnrollmentID IS NULL;
GO

-- Self join: compare students' grades within the same course
SELECT e1.CourseID,
       s1.StudentName AS Student1, e1.Grade AS Grade1,
       s2.StudentName AS Student2, e2.Grade AS Grade2
FROM Enrollment e1
JOIN Enrollment e2 ON e1.CourseID = e2.CourseID AND e1.StudentID < e2.StudentID
JOIN Students s1 ON e1.StudentID = s1.StudentID
JOIN Students s2 ON e2.StudentID = s2.StudentID
ORDER BY e1.CourseID;
GO


-- Aggregate functions

-- Count: students enrolled per course
SELECT c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses c LEFT JOIN Enrollment e ON c.CourseID = e.CourseID GROUP BY c.CourseName;
GO

-- Sum: total credits earned per student (passed courses only, Grade >= 40)
SELECT s.StudentName, SUM(c.CreditHours) AS TotalCreditsEarned FROM Students s JOIN Enrollment e ON s.StudentID = e.StudentID JOIN Courses c ON e.CourseID = c.CourseID WHERE e.Grade >= 40 GROUP BY s.StudentName;
GO

-- Avg: average grade per course
SELECT c.CourseName, AVG(e.Grade * 1.0) AS AverageGrade FROM Courses c JOIN Enrollment e ON c.CourseID = e.CourseID GROUP BY c.CourseName;
GO

-- Max/min: highest and lowest grade per course
SELECT c.CourseName, MAX(e.Grade) AS HighestGrade, MIN(e.Grade) AS LowestGrade FROM Courses c JOIN Enrollment e ON c.CourseID = e.CourseID GROUP BY c.CourseName;
GO

-- Grouping and filtering

-- Group by: students grouped by course
SELECT c.CourseName, s.StudentName, e.Grade
FROM Courses c JOIN Enrollment e ON c.CourseID = e.CourseID
JOIN Students s ON e.StudentID = s.StudentID ORDER BY c.CourseName, s.StudentName;
GO

-- Having: courses with average grade below 80
SELECT c.CourseName, AVG(e.Grade * 1.0) AS AverageGrade
FROM Courses c JOIN Enrollment e ON c.CourseID = e.CourseID
GROUP BY c.CourseName HAVING AVG(e.Grade * 1.0) < 80;
GO