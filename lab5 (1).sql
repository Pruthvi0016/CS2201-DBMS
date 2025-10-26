-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Lab Experiment 03: Implementation of different types of SQL functions.

-- -----------------------------------------------------------------------------------------------------------------------------------------
-- STUDENT NAME: Pruthvi Gowda R
-- USN: 1RVU24BCA0072
-- SECTION: BCA
-- -----------------------------------------------------------------------------------------------------------------------------------------
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;

-- Paste the Output below by execution of above command
-- root@localhost	RVU-PC-001	8.4.6	2025-09-08 10:26:17
create database company;
use company; 
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- PreCoded Relational Schema and Instance.
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- 1. create a table named Employee with EmpID ,FirstName,LastName Salary BirthDate HireDate 
create table Employee(EmpId varchar(15) primary key, fristname varchar(25), lastname varchar(20), salary int, brithdate date, hiredate date);

-- 2. Insert 10 records to employee;
insert into Employee values("b1001", "pruthvi", "r", 100000000, "2006-11-16", "2025-05-25");
insert into Employee values("b1002", "sai", "ram", 100000, "2007-05-16", "2023-05-25");
insert into Employee values("b1003", "yash", "h", -1, "2006-05-16", "2022-05-25");
insert into Employee values("b1004", "nandan", "j", 10000, "2006-11-26", "2021-05-25");
insert into Employee values("b1005", "sharen", "k", 1000000, "2004-04-30", "2020-05-25");
insert into Employee values("b1006", "neha", "kiran", 100000000, "2006-01-04", "2006-05-25");
insert into Employee values("b1007", "manoj", "s", 10000, "2004-06-6", "2023-05-25");
insert into Employee values("b1008", "harshitha", "y", 100000000, "2003-1-07", "2019-05-25");
insert into Employee values("b1009", "namish", "w", 1000, "2005-08-14", "2020-05-25");
insert into Employee values("b1010", "shishier", "b", -100000000, "2005-09-24", "2021-05-25");
select * from Employee;
-- 3. create a table named Orders with OrderID , OrderDate, totalAmount, EmpID(foreign key)  
create table Orders(OrderId varchar(20) primary key, Orderdate date, totalAmount int,EmpId varchar(10), foreign key(EmpId) references Employee(EmpId)); 
desc Orders;


-- 4. Insert 10 records to Orders
insert into Orders values ("A101", "2025-05-12", 15000,"b1001");
insert into Orders values ("A102", "2025-06-12", 1500,"b1002");
insert into Orders values ("A103", "2025-05-15", 1000,"b1003");
insert into Orders values ("A104", "2025-07-12", 15999,"b1004");
insert into Orders values ("A105", "2025-05-02", 1500,"b1005");
insert into Orders values ("A106", "2025-05-12", 15000,"b1006");
insert into Orders values ("A107", "2025-05-19", 17000,"b1007");
insert into Orders values ("A108", "2025-05-20", 18000,"b1008");
insert into Orders values ("A109", "2025-05-21", 19000,"b1009");
insert into Orders values ("A110", "2025-05-24", 15050,"b1010");
-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Print the Information of the Employee and Order Table. [ Hint: SELECT * FROM TABLENAME ]
-- Write the SQL Query below this line.
select *from Employee;
select * from Orders;



-- Output: 
-- 'b1001', 'pruthvi', 'r', '100000000', '2006-11-16', '2025-05-25'
-- 'b1002', 'sai', 'ram', '100000', '2007-05-16', '2023-05-25'
-- 'b1003', 'yash', 'h', '-1', '2006-05-16', '2022-05-25'
-- 'b1004', 'nandan', 'j', '10000', '2006-11-26', '2021-05-25'
-- 'b1005', 'sharen', 'k', '1000000', '2004-04-30', '2020-05-25'
-- 'b1006', 'neha', 'kiran', '100000000', '2006-01-04', '2006-05-25'
-- 'b1007', 'manoj', 's', '10000', '2004-06-06', '2023-05-25'
-- 'b1008', 'harshitha', 'y', '100000000', '2003-01-07', '2019-05-25'
-- 'b1009', 'namish', 'w', '1000', '2005-08-14', '2020-05-25'
-- 'b1010', 'shishier', 'b', '-100000000', '2005-09-24', '2021-05-25'

-- 'A101', '2025-05-12', '15000', 'b1001'
-- 'A102', '2025-06-12', '1500', 'b1002'
-- 'A103', '2025-05-15', '1000', 'b1003'
-- 'A104', '2025-07-12', '15999', 'b1004'
-- 'A105', '2025-05-02', '1500', 'b1005'
-- 'A106', '2025-05-12', '15000', 'b1006'
-- 'A107', '2025-05-19', '17000', 'b1007'
-- 'A108', '2025-05-20', '18000', 'b1008'
-- 'A109', '2025-05-21', '19000', 'b1009'
-- 'A110', '2025-05-24', '15050', 'b1010'


-- -----------------------------------------------------------------------------------------------------------------------------------------
-- Number Functions Section
-- ------------------------------------------------------------
/* a. Round Salaries: Round employee salaries to nearest integer */
select round(salary) from Employee;

-- Output: 
-- '100000000'
-- '100000'
-- '-1'
-- '10000'
-- '1000000'
-- '100000000'
-- '10000'
-- '100000000'
-- '1000'
-- '-100000000'

/* b. Absolute Values: Show absolute values of salaries */
select abs(salary) from Employee;
-- Output: 
-- '100000000'
-- '100000'
-- '-1'
-- '10000'
-- '1000000'
-- '100000000'
-- '10000'
-- '100000000'
-- '1000'
-- '-100000000'

/* c. Ceiling Values: Get ceiling values of order amounts */
select ceiling(totalAmount) as ceilingvalues from Orders;
-- Output: 
-- '15000'
-- '1500'
-- '1000'
-- '15999'
-- '1500'
-- '15000'
-- '17000'
-- '18000'
-- '19000'
-- '15050'

-- ------------------------------------------------------------
-- Aggregate Functions Section
-- ------------------------------------------------------------
/* a. Count of Employees: Find total number of employees */
select count(*) as employment from employee;
-- Output: 
-- '10'


/* b. Sum of Salaries: Calculate total salary expense */
select sum(salary) from employee;
-- Output: 
-- '201120999'


/* c. Average Order Amount: Find average order value */
select avg(totalamount) as Avergeorderamount from Orders;
-- Output: 
-- '11904.9000'

/* d. Max/Min Salary: Find highest and lowest salaries */
select Max(salary) from Employee;
-- Output: 
-- '100000000'

-- ------------------------------------------------------------
-- Character Functions Section
-- ------------------------------------------------------------
/* a. Case Conversion: Show names in uppercase and lowercase */
select upper(firstname) as uppercase from employee;
-- Output: 

/* b. Concatenate Names: Create full names */

-- Output: 

/* c. Extract Substring: Get first 3 characters of first names */

-- Output: 

-- ------------------------------------------------------------
-- Conversion Functions Section
-- ------------------------------------------------------------
/* Convert String to Date: Convert text to DATE type */

-- Output: 

-- ------------------------------------------------------------
-- Date Functions Section
-- ------------------------------------------------------------
/* a. Current Date/Time: Get current timestamp */

-- Output: 

/* b. Extract Year: Get year from order dates */

-- Output: 

/* c. Add Months: Add 3 months to order dates */

-- Output: 

/* d. Days Since Order: Calculate days between order date and now */
-- Output: 

-- END of the Task -- 