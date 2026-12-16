CREATE DATABASE REVISION
USE REVISION

CREATE TABLE DEPARTMENTS(DEPT_ID INT PRIMARY KEY, DEPT_NAME VARCHAR(50), LOCATION VARCHAR(50))

INSERT INTO DEPARTMENTS
VALUES
(10, 'IT', 'Mumbai'),
(20, 'Finance', 'Pune'),
(30, 'HR', 'Bangalore'),
(40, 'Sales', 'Hyderabad'),
(50, 'Analytics', 'Mumbai'),
(60, 'Operations', 'Delhi'),
(70, 'Legal', 'Chennai')

SELECT * FROM DEPARTMENTS

CREATE TABLE EMPLOYEES
(
    EMP_ID INT PRIMARY KEY,
    EMP_NAME VARCHAR(100),
    DEPT_ID INT,
    MANAGER_ID INT,
    SALARY DECIMAL(10,2),
    CITY VARCHAR(50),
    JOINING_DATE DATE,
    JOB_ROLE VARCHAR(50),

    CONSTRAINT FK_EMP_DEPT
    FOREIGN KEY (DEPT_ID)
    REFERENCES DEPARTMENTS(DEPT_ID),

    CONSTRAINT FK_EMP_MANAGER
    FOREIGN KEY (MANAGER_ID)
    REFERENCES EMPLOYEES(EMP_ID)
)

INSERT INTO EMPLOYEES
(EMP_ID, EMP_NAME, DEPT_ID, MANAGER_ID,
 SALARY, CITY, JOINING_DATE, JOB_ROLE)
VALUES
-- IT Department
(101, 'Rahul Sharma', 10, NULL, 150000, 'Mumbai', '2022-01-10', 'Developer'),
(102, 'Amit Verma', 10, NULL, 95000, 'Pune', '2022-03-15', 'Data Analyst'),
(103, 'Anjali Mehta', 10, NULL, 110000, 'Mumbai', '2023-05-20', 'Developer'),
(104, 'Priya Singh', 10, NULL, 85000, 'Delhi', '2023-07-11', 'Business Analyst'),
(105, 'Karan Patel', 10, NULL, 70000, 'Bangalore', '2024-02-18', 'Developer'),
(106, 'Sneha Joshi', 10, NULL, 60000, 'Mumbai', '2024-06-25', 'Data Analyst')

INSERT INTO EMPLOYEES
(EMP_ID, EMP_NAME, DEPT_ID, MANAGER_ID,
 SALARY, CITY, JOINING_DATE, JOB_ROLE)
VALUES
-- Finance Department
(107, 'Vikas Gupta', 20, NULL, 160000, 'Pune', '2022-02-12', 'Finance Manager'),
(108, 'Neha Kapoor', 20, NULL, 120000, 'Mumbai', '2022-04-18', 'Financial Analyst'),
(109, 'Rohit Desai', 20, NULL, 105000, 'Pune', '2023-01-15', 'Financial Analyst'),
(110, 'Pooja Nair', 20, NULL, 90000, 'Mumbai', '2023-08-21', 'Business Analyst'),
(111, 'Arjun Rao', 20, NULL, 80000, 'Hyderabad', '2024-03-10', 'Financial Analyst'),
(112, 'Meera Shah', 20, NULL, 65000, 'Pune', '2024-07-19', 'Accountant')

INSERT INTO EMPLOYEES
(EMP_ID, EMP_NAME, DEPT_ID, MANAGER_ID,
 SALARY, CITY, JOINING_DATE, JOB_ROLE)
VALUES
-- HR Department
(113, 'Sanjay Kumar', 30, NULL, 130000, 'Bangalore', '2022-01-20', 'HR Manager'),
(114, 'Divya Reddy', 30, NULL, 95000, 'Mumbai', '2022-05-14', 'HR Analyst'),
(115, 'Manish Jain', 30, NULL, 85000, 'Pune', '2023-02-17', 'HR Executive'),
(116, 'Kavita Rao', 30, NULL, 75000, 'Bangalore', '2023-06-23', 'HR Analyst'),
(117, 'Nitin Sinha', 30, NULL, 65000, 'Delhi', '2024-01-11', 'HR Executive'),
(118, 'Riya Malhotra', 30, NULL, 55000, 'Bangalore', '2024-09-05', 'Recruiter'),

-- Sales Department
(119, 'Deepak Mishra', 40, NULL, 140000, 'Hyderabad', '2022-03-12', 'Sales Manager'),
(120, 'Simran Kaur', 40, NULL, 100000, 'Mumbai', '2022-07-19', 'Sales Executive'),
(121, 'Varun Khanna', 40, NULL, 90000, 'Pune', '2023-03-25', 'Sales Executive'),
(122, 'Isha Gupta', 40, NULL, 80000, 'Hyderabad', '2023-09-16', 'Business Analyst'),
(123, 'Akash Yadav', 40, NULL, 70000, 'Delhi', '2024-04-22', 'Sales Executive'),
(124, 'Tanya Roy', 40, NULL, 60000, 'Hyderabad', '2024-08-13', 'Sales Executive'),

-- Analytics Department
(125, 'Mohit Bansal', 50, NULL, 155000, 'Mumbai', '2022-02-08', 'Analytics Manager'),
(126, 'Shreya Das', 50, NULL, 115000, 'Pune', '2022-06-15', 'Data Analyst'),
(127, 'Abhishek Roy', 50, NULL, 100000, 'Bangalore', '2023-04-12', 'Data Scientist'),
(128, 'Nisha Iyer', 50, NULL, 90000, 'Mumbai', '2023-11-19', 'Data Analyst'),
(129, 'Rakesh Pillai', 50, NULL, 75000, 'Delhi', '2024-02-14', 'Data Scientist'),
(130, 'Aarti Menon', 50, NULL, 65000, 'Pune', '2024-10-09', 'Data Analyst')

UPDATE EMPLOYEES
SET MANAGER_ID =
    CASE
        WHEN EMP_ID BETWEEN 102 AND 106 THEN 101
        WHEN EMP_ID BETWEEN 108 AND 112 THEN 107
        WHEN EMP_ID BETWEEN 114 AND 118 THEN 113
        WHEN EMP_ID BETWEEN 120 AND 124 THEN 119
        WHEN EMP_ID BETWEEN 126 AND 130 THEN 125
    END
WHERE EMP_ID BETWEEN 102 AND 130;

SELECT * FROM EMPLOYEES


CREATE TABLE PROJECTS
(
    PROJECT_ID INT PRIMARY KEY,
    PROJECT_NAME VARCHAR(100),
    DEPT_ID INT,
    BUDGET DECIMAL(15,2),
    START_DATE DATE,

    CONSTRAINT FK_PROJECT_DEPT
    FOREIGN KEY (DEPT_ID)
    REFERENCES DEPARTMENTS(DEPT_ID)
);

INSERT INTO PROJECTS
VALUES
(201, 'Banking Analytics', 10, 600000, '2023-01-10'),
(202, 'Cloud Migration', 10, 550000, '2024-02-15'),

(203, 'Financial Risk Analysis', 20, 700000, '2023-03-12'),
(204, 'Loan Prediction', 20, 500000, '2024-04-20'),

(205, 'Employee Engagement', 30, 600000, '2023-05-18'),
(206, 'HR Dashboard', 30, 550000, '2024-06-22'),

(207, 'Sales Performance', 40, 800000, '2023-07-10'),
(208, 'Customer Analysis', 40, 600000, '2024-08-14'),

(209, 'Business Intelligence', 50, 900000, '2023-09-15'),
(210, 'Predictive Analytics', 50, 700000, '2024-10-20');

CREATE TABLE EMPLOYEE_PROJECTS
(
    EMP_ID INT,
    PROJECT_ID INT,
    HOURS_WORKED INT,
    PROJECT_STATUS VARCHAR(30),

    PRIMARY KEY (EMP_ID, PROJECT_ID),

    FOREIGN KEY (EMP_ID)
    REFERENCES EMPLOYEES(EMP_ID),

    FOREIGN KEY (PROJECT_ID)
    REFERENCES PROJECTS(PROJECT_ID)
);


INSERT INTO EMPLOYEE_PROJECTS
VALUES
-- IT
(101, 201, 150, 'Completed'),
(101, 202, 120, 'In Progress'),
(102, 201, 100, 'Completed'),
(103, 202, 130, 'In Progress'),
(104, 201, 90, 'Completed'),
(105, 202, 110, 'In Progress'),

-- Finance
(107, 203, 160, 'Completed'),
(107, 204, 120, 'In Progress'),
(108, 203, 130, 'Completed'),
(109, 204, 100, 'In Progress'),
(110, 203, 90, 'Completed'),
(111, 204, 80, 'In Progress'),

-- HR
(113, 205, 140, 'Completed'),
(113, 206, 110, 'In Progress'),
(114, 205, 100, 'Completed'),
(115, 206, 120, 'In Progress'),
(116, 205, 90, 'Completed'),
(117, 206, 80, 'In Progress'),

-- Sales
(119, 207, 150, 'Completed'),
(119, 208, 130, 'In Progress'),
(120, 207, 110, 'Completed'),
(121, 208, 100, 'In Progress'),
(122, 207, 90, 'Completed'),
(123, 208, 85, 'In Progress'),

-- Analytics
(125, 209, 170, 'Completed'),
(125, 210, 150, 'In Progress'),
(126, 209, 130, 'Completed'),
(127, 210, 120, 'In Progress'),
(128, 209, 110, 'Completed'),
(129, 210, 100, 'In Progress');


CREATE TABLE CUSTOMERS
(
    CUSTOMER_ID INT PRIMARY KEY,
    CUSTOMER_NAME VARCHAR(100),
    CITY VARCHAR(50),
    REGION VARCHAR(50)
);

ALTER TABLE CUSTOMERS ADD REGION_ID INT 

INSERT INTO CUSTOMERS
(CUSTOMER_ID, CUSTOMER_NAME, CITY, REGION, REGION_ID)
VALUES
(1, 'ABC Technologies', 'Mumbai', 'West', 1),
(2, 'Global Finance', 'Pune', 'West', 1),
(3, 'Smart Solutions', 'Bangalore', 'South', 2),
(4, 'Future Retail', 'Hyderabad', 'South', 2),
(5, 'Digital World', 'Delhi', 'North', 3),
(6, 'Prime Industries', 'Kolkata', 'East', 4),
(7, 'Tech Innovations', 'Mumbai', 'West', 1),
(8, 'Business Hub', 'Pune', 'West', 1),
(9, 'Data Systems', 'Chennai', 'South', 2),
(10, 'NextGen Corp', 'Delhi', 'North', 3);


CREATE TABLE REGIONS
(
    REGION_ID INT PRIMARY KEY,
    REGION_NAME VARCHAR(50)
);

INSERT INTO REGIONS
VALUES
(1, 'West'),
(2, 'South'),
(3, 'North'),
(4, 'East');


ALTER TABLE CUSTOMERS
ADD CONSTRAINT FK_CUSTOMER_REGION
FOREIGN KEY (REGION_ID)
REFERENCES REGIONS(REGION_ID);

SELECT * FROM DEPARTMENTS
SELECT * FROM EMPLOYEES
SELECT * FROM PROJECTS
SELECT * FROM EMPLOYEE_PROJECTS
SELECT * FROM CUSTOMERS
SELECT * FROM REGIONS

--Assigements 
--1. Total count for each table using UNION ALL

SELECT 'DEPARTMENT' AS TABLE_NAME,
COUNT(*) AS TOTAL_RECORDS
FROM DEPARTMENTS

UNION ALL 
SELECT 'EMPLOYEES', COUNT(*)
FROM EMPLOYEES

UNION ALL 
SELECT 'PROJECTS', COUNT(*)
FROM PROJECTS

UNION ALL 
SELECT 'EMPLOYEE_PROJECTS', COUNT(*)
FROM EMPLOYEE_PROJECTS

UNION ALL 
SELECT 'CUSTOMERS', COUNT(*)
FROM CUSTOMERS

UNION ALL 
SELECT 'REGIONS', COUNT(*)
FROM REGIONS

--2. FIND THE TOTAL EMPLOYEE FROM EACH DEPARTMENT

SELECT D.DEPT_NAME, COUNT(E.EMP_ID) AS TOTAL_EMP FROM EMPLOYEES E
LEFT JOIN DEPARTMENTS D
ON D.DEPT_ID = E.DEPT_ID
GROUP BY D.DEPT_NAME

-- 3. FIND DEPARTMENT WISE AVERAGE SALARY OF EMPLOYEES

SELECT D.DEPT_NAME, AVG(E.SALARY) AS AVG_SALARY FROM EMPLOYEES E
LEFT JOIN DEPARTMENTS D
ON D.DEPT_ID = E.DEPT_ID
GROUP BY DEPT_NAME

-- 4. FIND ROLE WISE AVERAGE SALARY 
SELECT JOB_ROLE, AVG(SALARY) AS AVG_SALARY
FROM EMPLOYEES
GROUP BY JOB_ROLE

-- OVER () FUNCTION
--Two types of over function
--1. OVER() = Covering total table when calculating 
--3. OVER(PARTITION BY) = Covering partwise when calulating 

--IF We wanted to diplay every employee alongwith their salary or avg salary
--it perform calculation across entire result set

--5.Diplay every employee alongwith their salary or avg salary of entire average salary 

SELECT EMP_ID , EMP_NAME, SALARY, JOB_ROLE, AVG(SALARY) OVER() AS AVG_SALARY FROM EMPLOYEES

--6. Display JOB ROLE WISE AVERAGE SALARY WITH EMP NAME (only job role wise average)

SELECT EMP_ID , EMP_NAME, SALARY, JOB_ROLE, AVG(SALARY) OVER(PARTITION BY JOB_ROLE) AS AVG_SALARY FROM EMPLOYEES

--7. Display Employee name with max salary from over all salary

SELECT EMP_ID , EMP_NAME, CITY, SALARY, JOB_ROLE, max(SALARY) OVER() AS MAX_SALARY FROM EMPLOYEES

--8. Display city wise maximum salary with employee name (max by city)

SELECT EMP_ID , EMP_NAME, CITY, SALARY, JOB_ROLE, max(SALARY) OVER(PARTITION BY CITY) AS MAX_SALARY FROM EMPLOYEES

--9. Display city wise maximum salary with employee name (max by city) in SALARY WISE DESC ORDER 

SELECT EMP_ID , EMP_NAME, CITY, SALARY, JOB_ROLE, max(SALARY) OVER(PARTITION BY CITY) AS MAX_SALARY FROM EMPLOYEES
ORDER BY SALARY DESC

--WINDOW FUNCTION : ITS DIVIDED INTO THREE PART
--1. Ranking Function = ROW_NUMBER(), RANK, DENSE_RANK, NTILE
--2. AGGREGATION WINDOW FUNCTION = SUM , AVG, COUNT, MIN, MAX
--3. VALUES / OFFSET FUNCTIONS = LAG , LEAD , FIRST_VALUE, LAST_VALUES

--RANKING FUNCTION 

--1. ROW_NUMBER() = Assigns a unique squential sumber to every row . The function 'ROW_NUMBER' 
--must have an OVER clause with ORDER BY

SELECT EMP_NAME, CITY, JOB_ROLE, ROW_NUMBER() OVER(ORDER BY SALARY DESC) 
AS ROWNUMBER FROM EMPLOYEES

--2.RANK() = Assign a rank but skip the next rank when there is a TIE

SELECT EMP_NAME, CITY, JOB_ROLE, RANK() OVER(ORDER BY SALARY DESC) 
AS SALARY_RANK FROM EMPLOYEES

--In this case, two employees are having 10 rank and next rank is coming 12. To over this issue, we can
--use DENSE_RANK

--3.DENSE_RANK() = Assign a rank without skiping the next rank when there is a TIE

SELECT EMP_NAME, CITY, JOB_ROLE, DENSE_RANK() OVER(ORDER BY SALARY DESC) 
AS SALARY_RANK FROM EMPLOYEES

--4.NTILE() = Divide the record into a specified numbers of approximatly equal group(Bucket)
-- Divide employee into 4 salary group=

SELECT EMP_NAME, CITY, JOB_ROLE, NTILE(4) OVER(ORDER BY SALARY DESC) 
AS SALARY_GROUP FROM EMPLOYEES

--2. AGGREGATION WINDOW FUNCTION = SUM , AVG, COUNT, MIN, MAX
-- SYNTEX = UNBOUNDED PRECEDING AND CURRENT ROW 

--RUNNING TOTAL CALCULATION=

--Calculating the cumulative sum, row by row by joining date

SELECT EMP_NAME, JOINING_DATE,SALARY,SUM(SALARY) OVER(ORDER BY JOINING_DATE ROWS BETWEEN UNBOUNDED PRECEDING AND 
CURRENT ROW) AS RUNNING_TOAL FROM EMPLOYEES

--Calculating the cumulative average, row by row by joining date

SELECT EMP_NAME, JOINING_DATE,SALARY,AVG(SALARY) OVER(ORDER BY JOINING_DATE ROWS BETWEEN UNBOUNDED PRECEDING AND 
CURRENT ROW) AS RUNNING_TOAL FROM EMPLOYEES

--Calculating the cumulative count, row by row by joining date

SELECT EMP_NAME, JOINING_DATE,SALARY,COUNT(EMP_NAME) OVER(ORDER BY JOINING_DATE ROWS BETWEEN UNBOUNDED PRECEDING AND 
CURRENT ROW) AS EMP_COUNT FROM EMPLOYEES

--City wise cumulitive salary amount based on their salary 

SELECT EMP_NAME, JOINING_DATE, CITY, SALARY,SUM(SALARY) OVER(PARTITION BY CITY ORDER BY CITY ROWS BETWEEN UNBOUNDED PRECEDING AND 
CURRENT ROW) AS CITYWISE_SALARY FROM EMPLOYEES

-- City wise and joining date wise cumulitive salary 

SELECT EMP_NAME, JOINING_DATE, CITY, SALARY,SUM(SALARY) OVER(PARTITION BY CITY ORDER BY JOINING_DATE ROWS BETWEEN UNBOUNDED PRECEDING AND 
CURRENT ROW) AS DATEWISE_SALARY FROM EMPLOYEES

--Calculation of highest paid 3 employee

SELECT * FROM (SELECT EMP_NAME, CITY, JOB_ROLE, SALARY, ROW_NUMBER() OVER(ORDER BY SALARY DESC) 
AS SALARY_RANK1 FROM EMPLOYEES) AS T WHERE SALARY_RANK1 <=3

--3. VALUES / OFFSET FUNCTIONS = LAG , LEAD , FIRST_VALUE, LAST_VALUES

--LAG () = Retrive the values from a PREVIOUS row without using a self-join

SELECT EMP_NAME, JOINING_DATE, CITY, JOB_ROLE, LAG(SALARY) OVER(ORDER BY JOINING_DATE) 
AS PREVIOUS_SALARY FROM EMPLOYEES

--LEAD () = Retrive the values from a NEXT row without using a self-join

SELECT EMP_NAME, JOINING_DATE, CITY, JOB_ROLE, LEAD(SALARY) OVER(ORDER BY JOINING_DATE) 
AS PREVIOUS_SALARY FROM EMPLOYEES

--VIEW FUNCTION

SELECT * FROM EMPLOYEES 

CREATE VIEW EMP_VIEW AS SELECT EMP_ID, EMP_NAME, CITY FROM EMPLOYEES


--ACCESS THE VIEW

SELECT * FROM EMP_VIEW

CREATE VIEW DATA_ANALYST_VIEW AS SELECT EMP_ID, EMP_NAME,CITY FROM EMPLOYEES
WHERE JOB_ROLE = 'DATA ANALYST'

SELECT * FROM DATA_ANALYST_VIEW

--DROP VIEW VIEW NAME 

--ALTER VIEW =

ALTER VIEW EMP_VIEW AS SELECT EMP_ID, EMP_NAME, CITY , SALARY, JOINING_DATE FROM EMPLOYEES
WHERE SALARY  > 50000


UPDATE EMP_VIEW SET SALARY = 12345 WHERE EMP_NAME = 'Rahul sharma'

--Procedure function = stored procedure = pre-written collection of sql statement stored inside a database
--that we can execute whenever required 

/* syntex = 
CREATE PROCEDURE PROCEDURE_NAME
AS
BEGIN
-------SQL STATEMENT OR SYNTEX
END

EXEC PROCEDURE_NAME
*/

CREATE PROCEDURE GET_ALL_DATA
AS
BEGIN
SELECT * FROM EMPLOYEES
END

EXEC GET_ALL_DATA

CREATE PROCEDURE TOP_3_SALARY_RANK
AS
BEGIN
SELECT * FROM (SELECT EMP_NAME, CITY, JOB_ROLE, SALARY, ROW_NUMBER() OVER(ORDER BY SALARY DESC) 
AS SALARY_RANK1 FROM EMPLOYEES) AS T WHERE SALARY_RANK1 <=3
END

EXEC TOP_3_SALARY_RANK

--EXEC SP_HELP TABLE_NAME : To find brief detail of table 

EXEC SP_HELP EMPLOYEES

EXEC SP_HELP TOP_3_SALARY_RANK

--EXEC SP_HELPTEXT PROCEDURE_NAME : To find written syntex or text for creating procedure

EXEC SP_HELPTEXT 'TOP_3_SALARY_RANK'

--HR WANTS TO ADD A NEW EMPLOYEE TO THE EMPLOYEE DATABASE

CREATE PROCEDURE ADD_EMP
@EMP_ID INT,@EMP_NAME VARCHAR(50), @SALARY DECIMAL(10,2),@JOB_ROLE VARCHAR(50)
AS
BEGIN
INSERT INTO EMPLOYEES(EMP_ID,EMP_NAME,JOB_ROLE,SALARY)
VALUES(@EMP_ID,@EMP_NAME,@JOB_ROLE,@SALARY)
END

EXEC ADD_EMP
@EMP_ID = 00,
@EMP_NAME = 'RIO',
@SALARY = 900000,
@JOB_ROLE = 'Operations'

--CTE (Common table expression 
--TRIGGER - 
