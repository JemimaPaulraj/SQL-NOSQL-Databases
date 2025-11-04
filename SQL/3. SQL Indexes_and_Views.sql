/* 
1. MYSQL INDEXES:
* CREATE INDEX statement in SQL is used to create indexes in tables.
* The indexes are used to retrieve data from the database more quickly than others.
* The user can not see the indexes, and they are just used to speedup queries/searches.
* Note: Updating the table with indexes takes alot of time than updating a table without index
It is because the indexes also need an update.
so, only create indexes on those columns that will be frequently searched against.
1. Querying is fasther.
2. Insert or update or alter slows down the process.

2. MYSQL VIEWS:
* Views is a virtual table based on the result set of an SQL Query.
* It works well for simple queries not for updating, aggregating, groupby, having, union, left outer join, sub queries etc.
*/

#----------------------1. Indexing ----------------------------------------------------------------------------------------------------------------------
USE LEARNING;
SELECT * FROM PERSON;

# For 1 column
CREATE INDEX INDEX_FIRST_NAME ON PERSON(FIRST_NAME);
DESC PERSON;

# For multiple columns
CREATE INDEX INDEX_FIRST_NAME_AGE ON PERSON(FIRST_NAME,AGE);

# drop index
ALTER TABLE PERSON DROP INDEX INDEX_FIRST_NAME_AGE;

DROP TABLE STUDENT;
DROP TABLE DEPARTMENT;
#----------------------2. Views ---------------------------------------------------------------------------------------------------------

# TABLE 1
CREATE TABLE STUDENT(
STUDENT_ID INT AUTO_INCREMENT,
FIRST_NAME VARCHAR(25),
LAST_NAME VARCHAR(25),
AGE INT,
JOB VARCHAR(25),
PRIMARY KEY (STUDENT_ID));

INSERT INTO STUDENT (FIRST_NAME, LAST_NAME, AGE,JOB)
VALUES ('JEMIMA','PAULRAJ',27,'DATA SCIENTIST'), ('JENIFER','PAULRAJ',29,'DATA SCIENTIST'),('JEROME','PAULRAJ',26,'LAWYER');
SELECT * FROM STUDENT;

# TABLE 2
CREATE TABLE DEPARTMENT(
STUDENT_ID INT ,
DEPARTMENT_NAME VARCHAR(20),
FOREIGN KEY(STUDENT_ID) REFERENCES STUDENT(STUDENT_ID)
);

INSERT INTO DEPARTMENT VALUES(1,'CSE'),(2,'ECE');
SELECT * FROM DEPARTMENT;

SELECT FIRST_NAME, LAST_NAME , AGE, DEPARTMENT_NAME FROM STUDENT INNER JOIN DEPARTMENT USING (STUDENT_ID);

#Create as a view
CREATE VIEW MY_VIEW AS SELECT FIRST_NAME, LAST_NAME , AGE, DEPARTMENT_NAME FROM STUDENT INNER JOIN DEPARTMENT USING (STUDENT_ID);

# Display the view
SELECT * FROM MY_VIEW;

# Drop the view
DROP VIEW MY_VIEW;