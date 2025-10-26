-- Lab Experiment 01: Implementation of DDL Commands in SQL
-- STUDENT NAME: Pruthvi Gowda R
-- USN: 1RUA24BCA0072
-- SECTION: BCA

SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;
-- OUTPUT : [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]
-- root@localhost	RVU-PC-001	8.4.6	2025-08-18 11:37:15
-- Scenario: University Course Management System
-- CREATE AND LOAD THE database DBLab001
-- Write your SQL query below Codespace:
create database builder;
use builder;
-- Task 1: Create the Students Table
-- Create a table to store information about students.
-- Include the following columns:
-- 1. StudentID (Primary Key)
-- 2. FirstName
-- 3. LastName
-- 4. Email (Unique Constraint)
-- 5. DateOfBirth

-- Write your SQL query below Codespace:
create table students 
(StudentID varchar(10),
firstName varchar(15),
LastName varchar(15),
Email varchar(35),
DateOfBirth date);

DESC students; -- [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]
-- OUTPUT : Disclaimer - This code is not the part of the SQL Code
-- StudentID	varchar(10)	YES		
-- firstName	varchar(15)	YES		
-- LastName	varchar(15)	YES		
-- Email	varchar(35)	YES		
-- DateOfBirth	date	YES		
-- Alter the table and 2 new columns
-- Modify a column data type
alter table students modify LastName varchar(20);
desc students;
-- Rename a column
alter table students rename column LastName to LN;
desc students;
-- Drop a column
alter table students Drop column LN;
-- Rename the table
alter table students rename to students_data;
desc students_data;



-- Task 2: Create the Courses Table
-- Create a table to store information about courses.
-- Include the following columns:
-- - CourseID (Primary Key)
-- - CourseName
-- - Credits

-- Write your SQL query below Codespace:

create table Courses(
CourseID varchar(15) Primary key,
CourseNmae varchar(15),
Credits int);
DESC Courses; -- [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]

-- OUTPUT :# Field, Type, Null, Key, Default, Extra
-- 'CourseID', 'varchar(15)', 'NO', 'PRI', NULL, ''
-- 'CourseNmae', 'varchar(15)', 'YES', '', NULL, ''
-- 'Credits', 'int', 'YES', '', NULL, ''


-- Alter the table and 2 new columns
alter table Courses 
add(totalMarks numeric(5,2),
minimumAttendance numeric(5,2));
-- Modify a column data type
alter table Courses
modify CourseName varchar(30);
-- Rename a column
alter table Courses
rename column CourseName to CourseTiltle;
-- Drop a column
alter table Courses
drop minimumAttendance;
-- Rename the table
alter table Courses
rename to courseDetails;


-- Task 3: Create the Enrollments Table
-- Create a table to store course enrollment information.
-- Include the following columns:
-- - EnrollmentID (Primary Key)
-- - StudentID (Foreign Key referencing Students table)
-- - CourseID (Foreign Key referencing Courses table)
-- - EnrollmentDate

-- Write your SQL query below Codespace:

DESC ENROLLMENTS; -- [ [ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ] ]
-- OUTPUT :

-- Alter the table and 2 new columns
-- Modify a column data type
-- Rename a column
-- Drop a column
-- Rename the table

-- Task 4: Alter the Students Table
-- Add a column 'PhoneNumber' to store student contact numbers.

-- Write your SQL query below Codespace:

DESC STUDENTS; -- [[ COPYPASTE OF THE OUTPUT in CSV Format and terminate with ; ]]

-- Task 5: Modify the Courses Table
-- Change the data type of the 'Credits' column to DECIMAL.
-- Write your SQL query below Codespace:

-- Task 6: Drop Tables

SHOW TABLES; -- Before dropping the table

-- Drop the 'Courses' and 'Enrollments' tables from the database.
-- Write your SQL query below Codespace:

SHOW TABLES; -- After dropping the table Enrollement and Course

-- End of Lab Experiment 01
-- Upload the Completed worksheet in the google classroom with file name USN _ LabExperiment01
