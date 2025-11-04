/* SQL Constraints 
* SQL Constraints are used to specify any rules for the records in a table.
* Constraints can be used to limit the type of Data that can go into a table.
* It ensures the accuracy and Reliability of the records in the table. If there is any violation between the constraint and the record action, the action is aborted.
* Constraints can be column level or table level.
* column level constraints apply to a column, and table-level constraints apply to the whole table.

1. Not Null
2. Unique
3. Primary Key - Unique key
4. Foreign Key - Referencing a primary key of a table in another table as foreign key
5. check 
6. Default
7. Index
*/

#------------------------------------------------------------------------------------------------------------------------------------------
USE Learning;

# 1. Not Null - The values cannot be null
CREATE TABLE STUDENT(
ID INT NOT NULL,
FIRST_NAME VARCHAR(25) NOT NULL,
LAST_NAME VARCHAR(25) NOT NULL,
AGE INT);

DESC STUDENT;

ALTER TABLE STUDENT MODIFY AGE INT NOT NULL;

#---------------------------------------------------------------------------------------------------------------------------------------

# 2. Unique - The value should be unique
# 2.1 Created a table with column as unique value
CREATE TABLE PERSON(
ID INT NOT NULL,
FIRST_NAME VARCHAR(25) NOT NULL,
LAST_NAME VARCHAR(25) NOT NULL,
AGE INT NOT NULL,
UNIQUE(ID));

INSERT INTO PERSON VALUES (1,'JEMIMA','PAULRAJ',27);
INSERT INTO PERSON VALUES (1,'JENIFER','PAULRAJ',28); # This causes error

SELECT * FROM PERSON;

# 2.2 Add few columns as Unique 
ALTER TABLE PERSON ADD UNIQUE (FIRST_NAME);
DESC PERSON;

#2.3 combine 2 columns and make it as unique constraint
ALTER TABLE PERSON ADD CONSTRAINT CHECK_PERSON UNIQUE(FIRST_NAME,LAST_NAME);
SHOW INDEX FROM PERSON;

#2.4 Drop the index constraint
ALTER TABLE PERSON DROP INDEX CHECK_PERSON;

#---------------3. PRIMARY KEY -------------------------------------------------------------------------------------------------------------

# 3. Create a table with primary key

CREATE TABLE STAFF(
ID INT NOT NULL,
FIRST_NAME VARCHAR(20) NOT NULL,
LAST_NAME VARCHAR(20),
AGE INT,
CONSTRAINT PK_PERSON PRIMARY KEY(ID, FIRST_NAME) # or PRIMARY KEY(ID)--> for single value
);

DESC STAFF;

ALTER TABLE STAFF DROP PRIMARY KEY;

ALTER TABLE STAFF ADD PRIMARY KEY(ID); # for single column
ALTER TABLE STAFF ADD CONSTRAINT PK_STAFF PRIMARY KEY (ID, FIRST_NAME);

#---------------4. FOREIGN KEY -------------------------------------------------------------------------------------------------------------

# create table 1
CREATE TABLE STAFFS(
ID INT NOT NULL,
FIRST_NAME VARCHAR(20) NOT NULL,
LAST_NAME VARCHAR(20),
AGE INT,
PRIMARY KEY(ID)
);

# create table 2
CREATE TABLE DEPARTMENT(
ID INT NOT NULL,
DEPARTMENT_ID INT NOT NULL,
DEPARTMENT_NAME VARCHAR(20),
AGE INT,
PRIMARY KEY(DEPARTMENT_ID),
CONSTRAINT PK_PERSONDEPARTMENT FOREIGN KEY(ID) REFERENCES STAFFS(ID)
);

DESC DEPARTMENT;

#Later if you want to add foreign key
ALTER TABLE DEPARTMENT ADD FOREIGN KEY (ID) REFERENCES STAFFS(ID);

#---------------5. CHECK CONSTAINTS-------------------------------------------------------------------------------------------------------
CREATE TABLE Human(
ID INT NOT NULL,
FIRST_NAME VARCHAR(20) NOT NULL,
LAST_NAME VARCHAR(20),
AGE INT,
SALARY INT,
PRIMARY KEY(ID),
CHECK(SALARY < 50000)
);

INSERT INTO HUMAN VALUES (1,'JEMIMA','PAULRAJ',27,40000);
INSERT INTO HUMAN VALUES (1,'JEMIMA','PAULRAJ',27,70000); # This will throw error
SELECT * FROM HUMAN;

DROP TABLE HUMAN;
#---------------5. DEFAULT CONSTAINTS-------------------------------------------------------------------------------------------------------
CREATE TABLE Human(
ID INT NOT NULL,
FIRST_NAME VARCHAR(20) NOT NULL,
LAST_NAME VARCHAR(20),
CITY_NAME VARCHAR(20) DEFAULT 'CHENNAI'
);
DESC HUMAN;

# drop a default constraint
ALTER TABLE HUMAN ALTER CITY_NAME DROP DEFAULT;


