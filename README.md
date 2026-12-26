# 🎓 University Course Management System

### 💻 A MySQL-Based Database Management Project

**👩‍💻 Developed By:** Meera Kyada  
**🗄️ Database:** UniversityDB  
**⚙️ DBMS:** MySQL  
**⌨️ Language:** SQL  

---

## 📌 1. Project Overview

The **University Course Management System** is a database management project developed using MySQL. It is designed to manage university-related information such as students, courses, instructors, departments, and student enrollments.

This project demonstrates how relational databases store, organize, retrieve, and manage information using SQL queries.

## 🎯 2. Project Objectives

- To create and manage a university database.
- To store student, instructor, course, and department information.
- To manage student course enrollments.
- To perform CRUD operations.
- To understand table relationships.
- To practice SQL queries, joins, subqueries, and window functions.

## 🗄️ 3. Database Tables Structure

The database contains **5 tables with a total of 22 columns**.

| No. | Table Name | Columns | Total Columns |
|---|---|---|---:|
| 1 | Students | StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate | 6 |
| 2 | Courses | CourseID, CourseName, DepartmentID, Credits | 4 |
| 3 | Instructors | InstructorID, FirstName, LastName, Email, DepartmentID, Salary | 6 |
| 4 | Enrollments | EnrollmentID, StudentID, CourseID, EnrollmentDate | 4 |
| 5 | Departments | DepartmentID, DepartmentName | 2 |

### 📊 Database Summary

- **Total Tables:** 5
- **Total Columns:** 22
- **Database Name:** UniversityDB

## 🔗 4. Table Relationships

The project uses ID columns to connect related tables.

| Table | Primary Key | Related Column |
|---|---|---|
| Students | StudentID | Enrollments.StudentID |
| Courses | CourseID | Enrollments.CourseID |
| Instructors | InstructorID | DepartmentID |
| Departments | DepartmentID | Courses.DepartmentID |
| Enrollments | EnrollmentID | StudentID, CourseID |

### 🔄 Relationship Overview

- One Department can have multiple Courses.
- One Department can have multiple Instructors.
- One Student can have multiple Enrollments.
- One Course can have multiple Enrollments.
- Students and Courses have a many-to-many relationship through the Enrollments table.

**📝 Note:** The current SQL script uses related ID columns to represent these relationships. Explicit FOREIGN KEY constraints are not defined in the script.

## 💡 5. Main SQL Queries

The project includes 16 main SQL query operations.

### 🔹 Q1. CRUD Operations

Demonstrates INSERT, SELECT, UPDATE, and DELETE operations.

**Insert a new student:**

    INSERT INTO Students
    (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
    VALUES
    (99, 'Aarav', 'Patel', 'aarav@gmail.com', '2003-05-15', '2024-08-01');

**Display student records:**

    SELECT * FROM Students;

**Update student information:**

    UPDATE Students
    SET FirstName = 'Aarav Kumar'
    WHERE StudentID = 99;

**Delete student record:**

    DELETE FROM Students
    WHERE StudentID = 99;

### 🔹 Q2. Students Enrolled After 2022

    SELECT *
    FROM Students
    WHERE YEAR(EnrollmentDate) > 2022;

### 🔹 Q3. Courses in Mathematics Department

    SELECT *
    FROM Courses
    WHERE DepartmentID = 2
    LIMIT 5;

### 🔹 Q4. Count Students Per Course Using GROUP BY and HAVING

    SELECT CourseID, COUNT(StudentID) AS TotalStudents
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 5;

### 🔹 Q5. Students Enrolled in Both Courses

    SELECT StudentID
    FROM Enrollments
    WHERE CourseID IN (101, 102)
    GROUP BY StudentID
    HAVING COUNT(DISTINCT CourseID) = 2;

### 🔹 Q6. Students Enrolled in Either Course

    SELECT DISTINCT StudentID
    FROM Enrollments
    WHERE CourseID IN (101, 102);

### 🔹 Q7. Average Course Credits

    SELECT AVG(Credits) AS AverageCredits
    FROM Courses;

### 🔹 Q8. Highest Instructor Salary in Computer Science Department

    ALTER TABLE Instructors
    ADD Salary DECIMAL(10,2);

    SELECT MAX(i.Salary) AS HighestSalary
    FROM Instructors i
    INNER JOIN Departments d
    ON i.DepartmentID = d.DepartmentID
    WHERE d.DepartmentName = 'Computer Science';

### 🔹 Q9. Count Students in Each Department

    SELECT d.DepartmentName,
           COUNT(DISTINCT e.StudentID) AS TotalStudents
    FROM Departments d
    INNER JOIN Courses c
    ON d.DepartmentID = c.DepartmentID
    INNER JOIN Enrollments e
    ON c.CourseID = e.CourseID
    GROUP BY d.DepartmentID, d.DepartmentName;

### 🔹 Q10. INNER JOIN – Students and Courses

    SELECT s.FirstName, s.LastName, c.CourseName
    FROM Students s
    INNER JOIN Enrollments e
    ON s.StudentID = e.StudentID
    INNER JOIN Courses c
    ON e.CourseID = c.CourseID;

### 🔹 Q11. LEFT JOIN – All Students with Enrollment Details

    SELECT s.FirstName, s.LastName,
           e.CourseID, e.EnrollmentDate
    FROM Students s
    LEFT JOIN Enrollments e
    ON s.StudentID = e.StudentID;

### 🔹 Q12. Subquery – Students in Courses Having More Than 10 Students

    SELECT *
    FROM Students
    WHERE StudentID IN (
        SELECT StudentID
        FROM Enrollments
        WHERE CourseID IN (
            SELECT CourseID
            FROM Enrollments
            GROUP BY CourseID
            HAVING COUNT(StudentID) > 10
        )
    );

### 🔹 Q13. Extract Year from Enrollment Date

    SELECT EnrollmentID,
           YEAR(EnrollmentDate) AS EnrollmentYear
    FROM Enrollments;

### 🔹 Q14. CONCAT – Display Instructor Full Name

    SELECT CONCAT(FirstName, ' ', LastName) AS FullName
    FROM Instructors;

### 🔹 Q15. Running Total Using Window Function

    SELECT EnrollmentID, StudentID,
           COUNT(*) OVER (
               ORDER BY EnrollmentID
               ROWS BETWEEN UNBOUNDED PRECEDING
               AND CURRENT ROW
           ) AS RunningTotal
    FROM Enrollments;

### 🔹 Q16. CASE Statement – Senior and Junior Students

    SELECT StudentID, FirstName, LastName,
           CASE
               WHEN EnrollmentDate < '2023-01-01'
               THEN 'Senior'
               ELSE 'Junior'
           END AS StudentCategory
    FROM Students;

## 🛠️ 6. SQL Concepts Used

- 🏗️ CREATE DATABASE and CREATE TABLE
- ➕ INSERT, SELECT, UPDATE, DELETE
- ✏️ ALTER TABLE
- 🔍 WHERE and LIMIT
- 📊 GROUP BY and HAVING
- 📈 Aggregate Functions: COUNT(), AVG(), MAX()
- 🔗 INNER JOIN and LEFT JOIN
- 🔎 Subqueries
- 📅 Date Function: YEAR()
- 🔤 String Function: CONCAT()
- 🪟 Window Functions
- ⚖️ CASE Statement

## 📁 7. Project Structure

    University Course Management System/
    │
    ├── Final_Project.sql
    ├── output.txt
    └── README.md

| File Name | Description |
|---|---|
| Final_Project.sql | Contains database creation, tables, sample records, and SQL queries. |
| output.txt | Contains SQL query execution outputs. |
| README.md | Contains project documentation and details. |

## 📋 8. Sample Data

The project includes sample records in all five tables.

| Table Name | Number of Records |
|---|---:|
| Students | 10 |
| Courses | 2 |
| Instructors | 6 |
| Enrollments | 10 |
| Departments | 2 |
| **Total** | **30** |

## ▶️ 9. How to Run the Project

1. Install MySQL on your system.
2. Open Visual Studio Code.
3. Open the project folder.
4. Open `Final_Project.sql`.
5. Connect VS Code to your local MySQL server using a suitable MySQL extension.
6. Execute the SQL script.
7. The `UniversityDB` database and its tables will be created.
8. Execute the queries and check their outputs.

### ⚙️ Database Configuration

    CREATE DATABASE UniversityDB;
    USE UniversityDB;

**⚠️ Important:** The script does not contain DROP TABLE statements. Execute it in a fresh database environment to avoid table-already-exists errors. If the database has already been created, do not execute the CREATE DATABASE statement again.

## 🎓 10. Learning Outcomes

Through this project, I learned:

- How to create and manage a MySQL database.
- How to design tables and organize records.
- How to understand primary keys and table relationships.
- How to perform CRUD operations.
- How to retrieve data using different SQL queries.
- How to use joins, subqueries, aggregate functions, and window functions.
- How to manage and analyze relational database information.

## 🏁 11. Conclusion

The University Course Management System provides practical experience in database creation, table management, and SQL query execution. It demonstrates the use of important SQL concepts for managing university-related data in a structured way.

---

### 👩‍💻 Developed By: Meera Kyada

**✨ "Organizing University Data Through the Power of SQL!"**