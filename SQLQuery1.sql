--Student management System

CREATE DATABASE StudentManagement;

USE StudentManagement;


--User table for login

CREATE TABLE users (
    UserId INT PRIMARY KEY IDENTITY(1,1),
    username NVARCHAR(50) UNIQUE NOT NULL,
    password NVARCHAR(50) NOT NULL,
    role NVARCHAR(20) NOT NULL 
        CHECK (role IN ('Invigilator', 'Student'))
);


--student table 
CREATE TABLE students (
    id INT PRIMARY KEY IDENTITY(1,1),
    RollnNumber INT UNIQUE NOT NULL,
    name NVARCHAR(30) NOT NULL,
    maths INT CHECK (maths BETWEEN 1 AND 100),
    physics INT CHECK (physics BETWEEN 1 AND 100),
    chemistry INT CHECK (chemistry BETWEEN 1 AND 100),
    english INT CHECK (english BETWEEN 1 AND 100),
    programming INT CHECK (programming BETWEEN 1 AND 100),
    is_active BIT DEFAULT 1,
    UserId INT,
    FOREIGN KEY (UserId) REFERENCES users(UserId)
);





--=============stored Precedures===========



--student insertion 

CREATE PROCEDURE InsertStudent
    @p_RollNumber INT,
    @p_name NVARCHAR(30),
    @p_maths INT,
    @p_physics INT,
    @p_chemistry INT,
    @p_english INT,
    @p_programming INT,
    @p_UserId INT
AS
BEGIN
    INSERT INTO students 
    (RollnNumber, name, maths, physics, chemistry, english, programming, UserId)
    VALUES 
    (@p_RollNumber, @p_name, @p_maths, @p_physics, @p_chemistry, @p_english, @p_programming, @p_UserId);
END;



--Seaching the student data through roll no
CREATE PROCEDURE SearchStudentByRollNo
    @p_RollNumber INT
AS
BEGIN
    SELECT * FROM students
    WHERE RollnNumber = @p_RollNumber;
END;


--updating marks of the student through rollno
CREATE PROCEDURE UpdateStudentMarks
    @p_RollNumber INT,
    @p_maths INT,
    @p_physics INT,
    @p_chemistry INT,
    @p_english INT,
    @p_programming INT
AS
BEGIN
    UPDATE students
    SET maths = @p_maths,
        physics = @p_physics,
        chemistry = @p_chemistry,
        english = @p_english,
        programming = @p_programming
    WHERE RollnNumber = @p_RollNumber;
END;
GO


--displaying all student details including the marks
CREATE OR ALTER PROCEDURE DisplayStudents
AS
BEGIN
    SELECT 
        s.RollnNumber,
        s.name,
        s.maths,
        s.physics,
        s.chemistry,
        s.english,
        s.programming,
        s.is_active,
        u.username,
        u.role
    FROM students s
    LEFT JOIN users u ON s.UserId = u.UserId;
END;


--inserting staff to check