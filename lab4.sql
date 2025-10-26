-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Lab Experiment 02: Program 02 - Implementation of DML Commands in SQL ( INSERT , SELECT, UPDATE and DELETE )
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- STUDENT NAME: Pruthvi Gowda R 
-- USN:1RVUA24BCA0072
-- SECTION: A
-- -----------------------------------------------------------------------------------------------------------------------------------------
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;

-- Paste the Output below by execution of above command
-- 'root@localhost', 'RVU-PC-001', '8.4.6', '2025-09-01 11:25:41'
create database library;
use library;

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Scenario: You are managing a database for a library with two tables: Books and Members.
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Task 01: Create Tables [ Check the below mentioned Instructions:
-- Create the Books and Members tables with the specified structure.
-- Books Table and Member Table : 
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task with the Instructed Column in the session 
CREATE TABLE Books (
BookID INT Primary Key,
Title VARCHAR(255),
Author VARCHAR(255),
Published VARCHAR(255),
PublishedYear YEAR);

CREATE TABLE Member (
MemberID INT Primary Key,
FirstName VARCHAR(100),
LastName VARCHAR(100),
Email VARCHAR(255),
Phone VARCHAR(20));
drop table Member;
create table Members (Name varchar(20),Subscription_type varchar(20),date_joined date);
 DESC Books;
 DESC Members;
alter table Books add(available int,total int);

-- Paste the Output below for the given command ( DESC TableName;) 
-- 'BookID', 'int', 'NO', 'PRI', NULL, ''
-- 'Title', 'varchar(255)', 'YES', '', NULL, ''
-- 'Author', 'varchar(255)', 'YES', '', NULL, ''
-- 'Published', 'varchar(255)', 'YES', '', NULL, ''
-- 'PublishedYear', 'year', 'YES', '', NULL, ''

-- 'MemberID', 'int', 'NO', 'PRI', NULL, ''
-- 'FirstName', 'varchar(100)', 'YES', '', NULL, ''
-- 'LastName', 'varchar(100)', 'YES', '', NULL, ''
-- 'Email', 'varchar(255)', 'YES', '', NULL, ''
-- 'Phone', 'varchar(20)', 'YES', '', NULL, ''

-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 02: Insert a New Book
-- Instructions: Insert a book titled "1984_The Black Swan" by George Orwell (published in 1949) with 04 available copies and 10 Total copies. 
-- Populate other fields as needed.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.
insert into books values(1, "1984_The Black Swan", "George Orwell","Unknown",1949,05,10);
insert into books values (2, 'To Kill a Mockingbird', 'Harper Lee', 'J.B. Lippincott & Co.', 1960,45,98);
insert into books values(3, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Charles Scribner\'s Sons', 1925,89,75);
insert into books values (4, 'Brave New World', 'Aldous Huxley', 'Chatto & Windus', 1932,89,76);

SELECT * FROM books;

-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).
-- '1', '1984_The Black Swan', 'George Orwell', 'Unknown', 1949, '5', '10'
-- '2', 'To Kill a Mockingbird', 'Harper Lee', 'J.B. Lippincott & Co.', 1960, '45', '98'
-- '3', 'The Great Gatsby', 'F. Scott Fitzgerald', 'Charles Scribner\'s Sons', 1925, '89', '75'
-- '4', 'Brave New World', 'Aldous Huxley', 'Chatto & Windus', 1932, '89', '76'


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 03: Add New Members
-- Instructions: Insert two members: David Lee (Platinum, joined 2024-04-15) and Emma Wilson (Silver, joined 2024-05-22).
-- Populate other fields as needed.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.

insert into members values('David Lee', 'Platinum', '2024-04-15');
insert into members values('Emma Wilson', 'Silver', '2024-05-22');

select * from members;






-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).
-- 'David Lee', 'Platinum', '2024-04-15'
-- 'Emma Wilson', 'Silver', '2024-05-22'


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 04: Update Book Details 
-- Instructions: The library acquired 2 additional copies of "1984_The Black Swan". Update the Books table.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.
alter table books
add publishing_location varchar(25);
update books set publishing_location = 'Bangalore';







-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 05: Modify a Member's Information
-- Instructions: Update a member's membership type. Emma Wilson has upgraded her membership from 'Silver' to 'Gold'.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.








-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 06: Remove a Member
-- Instructions: Delete David Lee’s record from the Members table.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.








-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 09: Borrowing Table 
-- Instructions: Create a Borrowing table with foreign keys referencing Books and Members.
-- Subtask 1: Borrow a Book
-- Scenario:Emma Wilson (member_id = 2) borrows the book "The Catcher in the Rye" (book_id = 102) on 2024-06-01. Insert this record into the Borrowing table.
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.








-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Task 10: Find the name of Borrower who book = 102 [ Advance and Optional ]
-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Write the SQL Query below for above mentioned task.








-- Paste the Output below for the given command ( SELECT * FROM TABLE_NAME ).


-- ------------------------------------------------------------------------------------------------------------------------------------------
-- Final Task 00: ER Diagram - Instructions:
-- Draw an ER diagram for the library database. Additional Upload the scanned copy of the created ER Daigram in the Google Classroom.



-- END of the Task -- 