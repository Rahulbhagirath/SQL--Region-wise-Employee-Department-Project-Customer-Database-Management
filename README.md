****Assignment – Region wise Employee, Department, Project & Customer Database Management****

This assignment is a practical SQL Server Database Management and Data Analysis Project covering 
six interconnected tables. It demonstrates database creation, table relationships, joins, 
aggregate functions, window functions, CTE concepts, views, stored procedures and business-oriented SQL queries.

****Database structure – Six tables****

1. DEPARTMENTS : Dept_ID, Dept_name and location.

2. EMPLOYEES : Emp_id, Emp_Name, Dept_id, manager_ID, salary, city, joining date and job role.

3. PROJECTS : Project_id, project_name, Dept_id, budget and start date.

4. EMPLOYEE_PROJECTS : Emp_id, Project_id, hours_worked and project status.

5. CUSTOMERS : Customer_id, customer_name, city, region and region_ID.

6. REGIONS : region_ID and region_name.

Total : 91 records

****Database relationship diagram****

<img width="1536" height="1024" alt="Revision Database Relationship Diagram" src="https://github.com/user-attachments/assets/28116d47-e229-4793-81d5-9c42788cdba0" />

****Database Fundamentals,Advanced Querries & Analytical Functions****

This SQL Server assignment covers the fundamentals of database creation and management using `CREATE DATABASE` and `CREATE TABLE`, along with `PRIMARY KEY` and `FOREIGN KEY` to uniquely identify records and establish relationships between tables. It also includes `ALTER TABLE` to modify table structures, `UPDATE` to change existing records, `CASE WHEN THEN END` for conditional logic, and `SELF JOIN`, `INNER JOIN` and `LEFT JOIN` to retrieve related, matching and unmatched records. Aggregate functions such as `COUNT()`, `AVG()` and `MAX()`, together with `GROUP BY` and `UNION ALL`, are used to summarize and combine business data.

The assignment also covers advanced SQL concepts, particularly window functions such as `OVER()` and `PARTITION BY` for overall and group-wise calculations. Ranking functions including `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()` and `NTILE()` are used to assign rankings and divide records into groups. Analytical functions such as `SUM() OVER()` calculate running totals, while `LAG()` and `LEAD()` retrieve previous and next row values. `UNBOUNDED PRECEDING` and `CURRENT ROW` define the calculation range for cumulative analysis.

Finally, the assignment introduces database objects and automation using `CREATE VIEW`, `ALTER VIEW` and `DROP VIEW` to create, modify and remove views. Stored procedures are covered through `CREATE PROCEDURE` and `EXEC`, allowing frequently used SQL statements to be stored and executed when required. SQL Server system procedures such as `SP_HELP` and `SP_HELPTEXT` are also included to view table or database object information and inspect the SQL definition of stored procedures.

***Important quarries and Syntax***

<img width="1280" height="1024" alt="Screenshot (419)" src="https://github.com/user-attachments/assets/81ad95d4-8006-4256-8266-4f61c3b66dd5" />
<img width="1280" height="1024" alt="Screenshot (420)" src="https://github.com/user-attachments/assets/5f41236b-f89f-4cb2-9abb-cab7f11b971d" />
<img width="1280" height="1024" alt="Screenshot (422)" src="https://github.com/user-attachments/assets/ec7d8f7d-faed-43ce-b528-a21c7edbcd4a" />
<img width="1280" height="1024" alt="Screenshot (423)" src="https://github.com/user-attachments/assets/8fef350a-b116-4e0e-83c9-6dd2e29361dd" />
<img width="1280" height="1024" alt="Screenshot (424)" src="https://github.com/user-attachments/assets/25b90ea9-1698-4ae3-b0cd-3b884402ac47" />
<img width="1280" height="1024" alt="Screenshot (425)" src="https://github.com/user-attachments/assets/f343cb46-001d-472a-a11b-250962418050" />
<img width="1280" height="1024" alt="Screenshot (426)" src="https://github.com/user-attachments/assets/94bc6bb6-9826-4ca0-99a1-ab7015331774" />
<img width="1280" height="1024" alt="Screenshot (427)" src="https://github.com/user-attachments/assets/b9994ec7-338c-4be2-943e-a4e0afcd75be" />
<img width="1280" height="1024" alt="Screenshot (428)" src="https://github.com/user-attachments/assets/e98f581b-bcb5-447f-a7e9-bd10690ad28b" />
