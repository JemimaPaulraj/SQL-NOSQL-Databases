#--------------------------------------------------- DDL and DML Commands-----------------------------------------------------------------------------
/* DDL - Data Definition Language 
* Its used to define or change the structure(schema) of the database.
* Commands : CREATE , ALTER , TRUNCATE , DROP , RENAME

DML - Data Manipulation Language
* Its used to insert, update, and retrieve data inside tables.
* Commands : INSERT, UPDATE, DELETE, SELECT
*/
#------------------------------DDL Commands-------------------------------------------------------------------------------------------------------------

# 1. Create a new database

CREATE DATABASE Learning;
CREATE DATABASE IF NOT EXISTS Learning;

# 2.1 Drop the Database
DROP DATABASE Learning;

# 2.2 truncate the Database (removes all rows but keep the structure)
TRUNCATE TABLE Employees;

# 3. Show all the Databases and Tables
SHOW DATABASES;
SHOW TABLES;

# 4. Use the database
USE Learning;

# 5. Create a Table

CREATE TABLE Employees (
  ID INT auto_increment,
  NAME VARCHAR(200),
  SALARY DECIMAL(10,2),
  EMAIL_ID VARCHAR(100),
  PRIMARY KEY (ID)
);

# 6. Rename the Table Name
RENAME TABLE Employees TO Staff;

# 7. insert Data in the Table
INSERT INTO Employees (NAME, SALARY, EMAIL_ID)
VALUES ('JEMI', 10000.00, 'jemimapaulraj@gmail.com'),
       ('ANDRO', 20000.00, 'andromohankumar@gmail.com'),
       ('JENI', 30000.00, 'jeniferpaulraj@gmail.com'),
       ('JEROME', 40000.00, NULL);

# 8. Display the data in the Table
SELECT * FROM Employees;

# 9. Drop the Table
DROP TABLE Employees;

# 10. Display all the rows which has null values in Email_ID
SELECT * FROM Employees WHERE EMAIL_ID is null;

# 11. Display all the rows which is not null in Email_ID
SELECT * FROM Employees WHERE EMAIL_ID is not null;

# 12. Update the Email_ID which has null values
UPDATE Employees SET EMAIL_ID = 'jeromepaulraj@gmail.com' WHERE ID=4;

# 13. Delete the first record
DELETE FROM Employees WHERE ID = 1;

# 14. Alter the Table
# 14.1 Alter the Table and Add Column 
ALTER  TABLE Employees ADD LAST_NAME VARCHAR(25);
ALTER TABLE Employees ADD DOB Date;

UPDATE Employees SET LAST_NAME = 'Mohan Kumar'  WHERE ID = '2';
UPDATE Employees SET LAST_NAME = 'Paulraj'  WHERE ID = '3';
UPDATE Employees SET LAST_NAME = 'Jacob'  WHERE ID = '4';

# 14.2 Alter the Table and Modify the column
ALTER TABLE Employees MODIFY DOB YEAR;

# 14.3 Alter Table to Drop column
ALTER TABLE Employees DROP COLUMN DOB;

# 15. See the Schema
desc Employees;
