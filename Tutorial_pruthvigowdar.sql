create database School1;
use school1;
create table Student
( StudentID varchar(15) primary key,
FirstName varchar(20),
LastName varchar(20),
DOB date,
Class varchar(20),
Marks int,
City varchar(25));
create table Teacher
( TeacherID varchar(20) primary key,
FirstName varchar(25),
LastName varchar(25),
Subject varchar(25),
HireDate date,
Salary int);
create table Course
( CourseID varchar(25) primary key,
CourseName varchar(25),
Credits int);
create table Enrollment
( EnrollID varchar(25) primary key,
StudentID varchar(15),
foreign key Student(StudentID) references Student(StudentID),
courseID varchar(25),
foreign key Course(CourseID) references Course(CourseID),
grade varchar(1));
insert into Student values
(01, 'Neha','Kiran','2004-01-18','A',98, 'Bangalore'),
(02, 'Yashwanth','PV', '2006-05-16', 'A',100, 'Bangalore'),
(03, 'Harshitha', 'H','2006-11-11','A',95, 'Bidadi'),
(04, 'Hema','Sai','2006-03-16', 'B', 90, 'Bangalore'),
(05, 'Nandan', 'J', '2005-11-19', 'C', 99, 'Chinthamani');
insert into Teacher values
(01, 'Manish','Kumar', 'English', '2023-04-12', 100000),
(02, 'Sharath','Shetty', 'Maths', '2024-09-11', 150000),
(03, 'Maneesh', 'Rajan', 'Science', '2023-07-22',200000),
(04, 'Tanya', 'H','Physics','2022-09-30',100000),
(05, 'Sailaja', 'kumari', 'Computer', '2024-09-16',250000);
insert into Course values
(01,'Physics', 3),
(02, 'Chemistry', 3),
(03, 'Maths',3);
insert into Enrollment values
( 01, 01, 01,'A'),
(02,02,02, 'B'),
(03,03,03, 'C');
select * from Student;
/* # StudentID, FirstName, LastName, DOB, Class, Marks, City
'1', 'Neha', 'Kiran', '2004-01-18', 'A', '98', 'Bangalore'
'2', 'Yashwanth', 'PV', '2006-05-16', 'A', '100', 'Bangalore'
'3', 'Harshitha', 'H', '2006-11-11', 'A', '95', 'Bidadi'
'4', 'Hema', 'Sai', '2006-03-16', 'B', '90', 'Bangalore'
'5', 'Nandan', 'J', '2005-11-19', 'C', '99', 'Chinthamani'
*/

select right(coursename,3) from course;
select substr(coursename,length(coursename),3) from course;
# right(coursename,3)
/*'ics'
'try'
'ths'*/
select concat(FirstName,LastName) from Teacher;
/* # concat(FirstName,LastName)
'ManishKumar'
'SharathShetty'
'ManeeshRajan'
'TanyaH'
'Sailajakumari'
*/
select firstname,lastname, length(firstname) + length(lastname)
from Student;
/* # firstname, lastname, length(firstname) + length(lastname)
'Neha', 'Kiran', '9'
'Yashwanth', 'PV', '11'
'Harshitha', 'H', '10'
'Hema', 'Sai', '7'
'Nandan', 'J', '7'
*/

SELECT REPLACE(CourseName, 'Maths', 'Mathematics') AS UpdatedCourse
FROM Course;
# UpdatedCourse
/*'Physics'
'Chemistry'
'Mathematics'*/
select abs(max(Marks) - min(marks))
from Student;
/* # abs(max(Marks) - min(marks))
'10'
*/
select round(salary,-3)
from Teacher;
/*# round(salary,-3)
'100000'
'150000'
'200000'
'100000'
'250000'
*/
select CourseName, sqrt(credits)
from Course;
/*# CourseName, sqrt(credits)
'Physics', '1.7320508075688772'
'Chemistry', '1.7320508075688772'
'Maths', '1.7320508075688772'
*/
select StudentID, Marks, ceil(marks),floor(marks)
from Student;
/*# StudentID, Marks, ceil(marks), floor(marks)
'1', '98', '98', '98'
'2', '100', '100', '100'
'3', '95', '95', '95'
'4', '90', '90', '90'
'5', '99', '99', '99'
*/
select sum(marks)%5
from Student;
/*# sum(marks)%5
'2'
*/
select now()
from dual;
/*# now()
'2025-09-10 17:11:15'
*/
select TeacherID, year(HireDate), month(HireDate)
from Teacher;
/*# TeacherID, year(HireDate), month(HireDate)
'1', 2023, '4'
'2', 2024, '9'
'3', 2023, '7'
'4', 2022, '9'
'5', 2024, '9'
*/
select *
from student
where month(DOB)=1;
/*# StudentID, FirstName, LastName, DOB, Class, Marks, City
'1', 'Neha', 'Kiran', '2004-01-18', 'A', '98', 'Bangalore'
*/
SELECT TeacherID, DATEDIFF(CURDATE(), HireDate)
FROM Teacher;
/*# TeacherID, DATEDIFF(CURDATE(), HireDate)
'1', '882'
'2', '364'
'3', '781'
'4', '1076'
'5', '359'
*/
select count(*)
from Student;
/*# count(*)
'5'
*/
select avg(salary)
from Teacher;
/*# avg(salary)
'160000.0000'
*/
select max(marks),min(marks)
from Student;
/*# max(marks), min(marks)
'100', '90'
*/