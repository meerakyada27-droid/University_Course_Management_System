
-- ============================================================
-- PROJECT TITLE : UNIVERSITY COURSE MANAGEMENT SYSTEM
-- DATABASE      : UniversityDB
-- DBMS          : MySQL
-- DEVELOPED BY  : Meera Kyada
-- ============================================================

-- ============================================
-- DATABASE CREATION
-- ============================================
CREATE DATABASE IF NOT EXISTS UniversityDB;
USE UniversityDB;

-- =====================================================
-- STEP 1: CREATE STUDENTS TABLE
-- =====================================================

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);


-- INSERT STUDENTS DATA

INSERT INTO Students
(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'Riddhi', 'Patel', 'riddhi@gmail.com', '2002-05-15', '2022-08-01'),
(2, 'Priyanka', 'Shah', 'priyanka@gmail.com', '2003-03-20', '2023-07-10'),
(3, 'Anika', 'Joshi', 'anika@gmail.com', '2001-11-25', '2021-08-15'),
(4, 'Meena', 'Desai', 'meena@gmail.com', '2002-09-12', '2024-06-05'),
(5, 'Jay', 'Mehta', 'jay@gmail.com', '2003-01-30', '2022-07-20'),
(6, 'Khushi', 'Dave', 'khushi@gmail.com', '2002-12-08', '2023-08-01'),
(7, 'Aarav', 'Patel', 'aarav@gmail.com', '2002-04-10', '2022-08-01'),
(8, 'Diya', 'Shah', 'diya@gmail.com', '2003-06-15', '2023-07-10'),
(9, 'Krish', 'Joshi', 'krish@gmail.com', '2001-02-20', '2021-08-15'),
(10, 'Nisha', 'Desai', 'nisha@gmail.com', '2002-10-05', '2024-06-05');


-- DISPLAY STUDENTS DATA

SELECT * FROM Students;


-- =====================================================
-- STEP 2: CREATE COURSES TABLE
-- =====================================================

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT
);


-- INSERT COURSES DATA

INSERT INTO Courses
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);


-- DISPLAY COURSES DATA

SELECT * FROM Courses;


-- =====================================================
-- STEP 3: CREATE INSTRUCTORS TABLE
-- =====================================================

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT
);


-- INSERT INSTRUCTORS DATA

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(1, 'Mayank', 'Sharma', 'mayank@gmail.com', 1),
(2, 'Kinjal', 'Patel', 'kinjal@gmail.com', 2),
(3, 'Anu', 'Mehta', 'anu@gmail.com', 1),
(4, 'Sneha', 'Shah', 'sneha@gmail.com', 2),
(5, 'Hiral', 'Desai', 'hiral@gmail.com', 1),
(6, 'Vishal', 'Joshi', 'vishal@gmail.com', 2);


-- DISPLAY INSTRUCTORS DATA

SELECT * FROM Instructors;


-- =====================================================
-- STEP 4: CREATE ENROLLMENTS TABLE
-- =====================================================

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE
);


-- INSERT ENROLLMENTS DATA

INSERT INTO Enrollments
(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 101, '2023-07-10'),
(3, 3, 101, '2021-08-15'),
(4, 4, 101, '2024-06-05'),
(5, 5, 101, '2022-07-20'),
(6, 6, 101, '2023-08-01'),
(7, 1, 102, '2022-08-01'),
(8, 2, 102, '2023-07-10'),
(9, 7, 102, '2022-08-01'),
(10, 8, 102, '2023-07-10');


-- DISPLAY ENROLLMENTS DATA

SELECT * FROM Enrollments;


-- =====================================================
-- STEP 5: CREATE DEPARTMENTS TABLE
-- =====================================================

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100)
);


-- INSERT DEPARTMENTS DATA

INSERT INTO Departments
(DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics');


-- DISPLAY DEPARTMENTS DATA

SELECT * FROM Departments;


-- =====================================================
-- QUESTION 1: PERFORM CRUD OPERATIONS ON ALL TABLES
-- =====================================================

-- CRUD ON STUDENTS TABLE

-- CREATE: Insert a new student
INSERT INTO Students VALUES
(99, 'Test', 'Student', 'test@gmail.com', '2003-01-01', '2024-01-01');

-- READ: Display student record
SELECT * FROM Students WHERE StudentID = 99;

-- UPDATE: Update student email
UPDATE Students
SET Email = 'updated@gmail.com'
WHERE StudentID = 99;

-- DELETE: Delete student record
DELETE FROM Students WHERE StudentID = 99;


-- CRUD ON COURSES TABLE

-- CREATE: Insert a new course
INSERT INTO Courses VALUES
(199, 'Test Course', 1, 3);

-- READ: Display course record
SELECT * FROM Courses WHERE CourseID = 199;

-- UPDATE: Update course credits
UPDATE Courses
SET Credits = 4
WHERE CourseID = 199;

-- DELETE: Delete course record
DELETE FROM Courses WHERE CourseID = 199;


-- CRUD ON INSTRUCTORS TABLE

-- CREATE: Insert a new instructor
INSERT INTO Instructors VALUES
(99, 'Test', 'Teacher', 'testteacher@gmail.com', 1);

-- READ: Display instructor record
SELECT * FROM Instructors WHERE InstructorID = 99;

-- UPDATE: Update instructor email
UPDATE Instructors
SET Email = 'newteacher@gmail.com'
WHERE InstructorID = 99;

-- DELETE: Delete instructor record
DELETE FROM Instructors WHERE InstructorID = 99;


-- CRUD ON ENROLLMENTS TABLE

-- CREATE: Insert a new enrollment
INSERT INTO Enrollments VALUES
(99, 1, 101, '2024-01-01');

-- READ: Display enrollment record
SELECT * FROM Enrollments WHERE EnrollmentID = 99;

-- UPDATE: Update enrollment date
UPDATE Enrollments
SET EnrollmentDate = '2024-02-01'
WHERE EnrollmentID = 99;

-- DELETE: Delete enrollment record
DELETE FROM Enrollments WHERE EnrollmentID = 99;


-- CRUD ON DEPARTMENTS TABLE

-- CREATE: Insert a new department
INSERT INTO Departments VALUES
(99, 'Testing Department');

-- READ: Display department record
SELECT * FROM Departments WHERE DepartmentID = 99;

-- UPDATE: Update department name
UPDATE Departments
SET DepartmentName = 'Updated Department'
WHERE DepartmentID = 99;

-- DELETE: Delete department record
DELETE FROM Departments WHERE DepartmentID = 99;


-- =====================================================
-- QUESTION 2: RETRIEVE STUDENTS WHO ENROLLED AFTER 2022
-- =====================================================

SELECT *
FROM Students
WHERE EnrollmentDate >= '2023-01-01';


-- =====================================================
-- QUESTION 3: RETRIEVE COURSES OFFERED BY MATHEMATICS
-- DEPARTMENT WITH A LIMIT OF 5 COURSES
-- =====================================================

SELECT c.CourseID, c.CourseName, c.DepartmentID, c.Credits
FROM Courses c
INNER JOIN Departments d
ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;


-- =====================================================
-- QUESTION 4: COUNT STUDENTS ENROLLED IN EACH COURSE
-- FILTER COURSES HAVING MORE THAN 5 STUDENTS
-- =====================================================

SELECT c.CourseName,
       COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Courses c
INNER JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(DISTINCT e.StudentID) > 5;


-- =====================================================
-- QUESTION 5: FIND STUDENTS ENROLLED IN BOTH
-- INTRODUCTION TO SQL AND DATA STRUCTURES
-- =====================================================

SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;


-- =====================================================
-- QUESTION 6: FIND STUDENTS ENROLLED IN EITHER
-- INTRODUCTION TO SQL OR DATA STRUCTURES
-- =====================================================

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');


-- =====================================================
-- QUESTION 7: CALCULATE AVERAGE CREDITS
-- FOR ALL COURSES
-- =====================================================

SELECT AVG(Credits) AS AverageCredits
FROM Courses;


-- =====================================================
-- QUESTION 8: FIND MAXIMUM SALARY OF INSTRUCTORS
-- IN COMPUTER SCIENCE DEPARTMENT
-- =====================================================

-- ADD SALARY COLUMN WHEN REQUIRED

ALTER TABLE Instructors
ADD COLUMN Salary DECIMAL(10,2);

-- UPDATE INSTRUCTOR SALARIES

UPDATE Instructors
SET Salary = CASE
    WHEN InstructorID = 1 THEN 55000
    WHEN InstructorID = 2 THEN 60000
    WHEN InstructorID = 3 THEN 45000
    WHEN InstructorID = 4 THEN 50000
    WHEN InstructorID = 5 THEN 65000
    WHEN InstructorID = 6 THEN 48000
END;

-- FIND MAXIMUM SALARY IN COMPUTER SCIENCE

SELECT MAX(i.Salary) AS MaximumSalary
FROM Instructors i
INNER JOIN Departments d
ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';


-- =====================================================
-- QUESTION 9: COUNT STUDENTS ENROLLED
-- IN EACH DEPARTMENT
-- =====================================================

SELECT d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
INNER JOIN Courses c
ON d.DepartmentID = c.DepartmentID
INNER JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;


-- =====================================================
-- QUESTION 10: INNER JOIN
-- RETRIEVE STUDENTS AND THEIR CORRESPONDING COURSES
-- =====================================================

SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;


-- =====================================================
-- QUESTION 11: LEFT JOIN
-- RETRIEVE ALL STUDENTS AND THEIR COURSES, IF ANY
-- =====================================================

SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID
LEFT JOIN Courses c
ON e.CourseID = c.CourseID;


-- =====================================================
-- QUESTION 12: SUBQUERY
-- FIND STUDENTS ENROLLED IN COURSES
-- THAT HAVE MORE THAN 10 STUDENTS
-- =====================================================

SELECT StudentID, FirstName, LastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(DISTINCT StudentID) > 10
    )
);


-- =====================================================
-- QUESTION 13: EXTRACT YEAR FROM ENROLLMENT DATE
-- =====================================================

SELECT StudentID, FirstName, LastName,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;


-- =====================================================
-- QUESTION 14: CONCATENATE INSTRUCTOR FIRST AND LAST NAME
-- =====================================================

SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorName
FROM Instructors;


-- =====================================================
-- QUESTION 15: CALCULATE RUNNING TOTAL OF STUDENTS
-- ENROLLED IN COURSES
-- =====================================================

SELECT c.CourseID,
       c.CourseName,
       COUNT(e.StudentID) AS TotalStudents,
       SUM(COUNT(e.StudentID)) OVER (
           ORDER BY c.CourseID
       ) AS RunningTotal
FROM Courses c
LEFT JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName;


-- =====================================================
-- QUESTION 16: LABEL STUDENTS AS SENIOR OR JUNIOR
-- BASED ON ENROLLMENT DATE
-- =====================================================

SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
           THEN 'Senior'
           ELSE 'Junior'
       END AS StudentStatus
FROM Students;


-- =====================================================
-- PROJECT COMPLETED
-- =====================================================

-- DISPLAY ALL TABLES

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;
