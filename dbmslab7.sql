-- Lab Experiment 08: Implementation of Procedure (Insert, Update, and Delete)
-- STUDENT NAME: Pruthvi Gowda R
-- USN: 1RVUN24BCA0072
-- SECTION: A

-- Step 1: Display System Info
SELECT USER(), 
       @@hostname AS Host_Name, 
       VERSION() AS MySQL_Version, 
       NOW() AS Current_Date_Time;
-- OUTPUT : [ root@localhost, RVU-PC-011, 8.4.6, 2025-10-13 06:17:31 ];


-- Step 2: Create and use Database
CREATE DATABASE DBLab008;
USE DBLab008;


-- Step 3: Create Employee Table
CREATE TABLE Employee (
    empid INT PRIMARY KEY,
    empname VARCHAR(50),
    age INT,
    salary DECIMAL(10,2),
    designation VARCHAR(30),
    address VARCHAR(100),
    date_of_join DATE
);

-- Step 4: Insert 10 Sample Records
INSERT INTO Employee VALUES
(1, 'Ramesh', 25, 30000, 'Clerk', 'Bangalore', '2020-05-10'),
(2, 'Suresh', 30, 45000, 'Manager', 'Mysore', '2018-08-15'),
(3, 'Mahesh', 35, 25000, 'Accountant', 'Hubli', '2019-09-12'),
(4, 'Kiran', 28, 20000, 'Intern', 'Tumkur', '2023-03-01'),
(5, 'Divya', 40, 55000, 'Manager', 'Bangalore', '2015-02-20'),
(6, 'Anu', 22, 18000, 'Clerk', 'Chikmagalur', '2022-11-09'),
(7, 'Sneha', 45, 60000, 'HR', 'Mysore', '2014-01-10'),
(8, 'Ravi', 38, 42000, 'Developer', 'Bangalore', '2017-07-17'),
(9, 'Kavya', 26, 21000, 'Intern', 'Udupi', '2021-06-01'),
(10, 'Pooja', 50, 70000, 'Manager', 'Mangalore', '2012-04-03');


-- ========================================
-- A. INSERT PROCEDURES
-- ========================================

-- 1️⃣ Procedure: Insert Employee with all fields
DELIMITER //
CREATE PROCEDURE InsertEmployee(
    IN pid INT,
    IN pname VARCHAR(50),
    IN page INT,
    IN psalary DECIMAL(10,2),
    IN pdesignation VARCHAR(30),
    IN paddress VARCHAR(100),
    IN pdate DATE
)
BEGIN
    INSERT INTO Employee VALUES(pid, pname, page, psalary, pdesignation, paddress, pdate);
END //
DELIMITER ;

-- Example Call:
-- CALL InsertEmployee(11, 'Vijay', 29, 35000, 'Developer', 'Hassan', '2024-01-05');


-- 2️⃣ Procedure: Insert with age validation (18–60)
DELIMITER //
CREATE PROCEDURE InsertEmployee_AgeCheck(
    IN pid INT,
    IN pname VARCHAR(50),
    IN page INT,
    IN psalary DECIMAL(10,2),
    IN pdesignation VARCHAR(30),
    IN paddress VARCHAR(100),
    IN pdate DATE
)
BEGIN
    IF page BETWEEN 18 AND 60 THEN
        INSERT INTO Employee VALUES(pid, pname, page, psalary, pdesignation, paddress, pdate);
    ELSE
        SELECT 'Invalid age, employee not added.' AS Message;
    END IF;
END //
DELIMITER ;

-- Example Call:
-- CALL InsertEmployee_AgeCheck(12, 'Asha', 65, 25000, 'Clerk', 'Bangalore', '2024-04-12');


-- 3️⃣ Procedure: Insert with default salary if NULL
DELIMITER //
CREATE PROCEDURE InsertEmployee_DefaultSalary(
    IN pid INT,
    IN pname VARCHAR(50),
    IN page INT,
    IN psalary DECIMAL(10,2),
    IN pdesignation VARCHAR(30),
    IN paddress VARCHAR(100),
    IN pdate DATE
)
BEGIN
    IF psalary IS NULL THEN
        SET psalary = 20000;
    END IF;
    INSERT INTO Employee VALUES(pid, pname, page, psalary, pdesignation, paddress, pdate);
END //
DELIMITER ;

-- Example Call:
-- CALL InsertEmployee_DefaultSalary(13, 'Naveen', 31, NULL, 'Technician', 'Mysore', '2025-02-02');


-- 4️⃣ Procedure: Insert 3 Employees at once
DELIMITER //
CREATE PROCEDURE InsertMultipleEmployees()
BEGIN
    INSERT INTO Employee VALUES (14, 'Rohit', 29, 40000, 'Developer', 'Bangalore', '2024-03-10');
    INSERT INTO Employee VALUES (15, 'Nisha', 27, 22000, 'Clerk', 'Mandya', '2023-09-21');
    INSERT INTO Employee VALUES (16, 'Harish', 33, 50000, 'Manager', 'Mangalore', '2022-06-18');
END //
DELIMITER ;

-- Example Call:
-- CALL InsertMultipleEmployees();


-- ========================================
-- B. UPDATE PROCEDURES
-- ========================================

-- 1️⃣ Update salary based on empid
DELIMITER //
CREATE PROCEDURE UpdateSalary(
    IN pid INT,
    IN newsalary DECIMAL(10,2)
)
BEGIN
    UPDATE Employee SET salary = newsalary WHERE empid = pid;
END //
DELIMITER ;

-- CALL UpdateSalary(3, 35000);


-- 2️⃣ Increment salary by 10% for Managers
DELIMITER //
CREATE PROCEDURE IncrementManagerSalary()
BEGIN
    UPDATE Employee SET salary = salary * 1.10 WHERE designation = 'Manager';
END //
DELIMITER ;

-- CALL IncrementManagerSalary();


-- 3️⃣ Update designation by empid
DELIMITER //
CREATE PROCEDURE UpdateDesignation(
    IN pid INT,
    IN newdesig VARCHAR(30)
)
BEGIN
    UPDATE Employee SET designation = newdesig WHERE empid = pid;
END //
DELIMITER ;

-- CALL UpdateDesignation(1, 'Senior Clerk');


-- 4️⃣ Update address by empid
DELIMITER //
CREATE PROCEDURE UpdateAddress(
    IN pid INT,
    IN newaddr VARCHAR(100)
)
BEGIN
    UPDATE Employee SET address = newaddr WHERE empid = pid;
END //
DELIMITER ;

-- CALL UpdateAddress(4, 'Davangere');


-- 5️⃣ Conditional salary update (age > 40)
DELIMITER //
CREATE PROCEDURE ConditionalSalaryUpdate(
    IN pid INT,
    IN newSalary DECIMAL(10,2)
)
BEGIN
    DECLARE empAge INT;
    SELECT age INTO empAge FROM Employee WHERE empid = pid;

    IF empAge > 40 THEN
        UPDATE Employee SET salary = newSalary WHERE empid = pid;
    ELSE
        SELECT 'Not eligible for salary update.' AS Message;
    END IF;
END //
DELIMITER ;

-- CALL ConditionalSalaryUpdate(6, 50000);


-- ========================================
-- C. DELETE PROCEDURES
-- ========================================

-- 1️⃣ Delete by empid
DELIMITER //
CREATE PROCEDURE DeleteEmployee(IN pid INT)
BEGIN
    DELETE FROM Employee WHERE empid = pid;
END //
DELIMITER ;

-- CALL DeleteEmployee(10);


-- 2️⃣ Delete all employees of a given designation
DELIMITER //
CREATE PROCEDURE DeleteByDesignation(IN pdesig VARCHAR(30))
BEGIN
    DELETE FROM Employee WHERE designation = pdesig;
END //
DELIMITER ;

-- CALL DeleteByDesignation('Intern');


-- 3️⃣ Delete employees with salary < 15000
DELIMITER //
CREATE PROCEDURE DeleteBySalaryRange()
BEGIN
    DELETE FROM Employee WHERE salary < 15000;
END //
DELIMITER ;

-- CALL DeleteBySalaryRange();


-- 4️⃣ Delete employees who joined before 2015
DELIMITER //
CREATE PROCEDURE DeleteByJoiningYear()
BEGIN
    DELETE FROM Employee WHERE YEAR(date_of_join) < 2015;
END //
DELIMITER ;

-- CALL DeleteByJoiningYear();

-- ========================================
-- END OF LAB EXPERIMENT 08
-- ========================================
