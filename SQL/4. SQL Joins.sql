/* 
SQL JOINS :
1. Inner Join - Common to both tables displays
2. Left Join - Joins all the data from left and common data from right
3. Right Join - Joins all the data from right and only common data from left
4. Full Join - Joins all the data from both tables. combines left join and right join
5. Cross Join - Joins each and every data of a table with each and every data of other table.
6. Natural Join - automaticalls joins table based on same column name.
*/
USE Learning;

SELECT * FROM STUDENT;
SELECT * FROM DEPARTMENT;

#------------ 1. INNER JOIN---------------------------------------------------------------------------------------------------------------
# if you want all the columns of both tables
SELECT * FROM STUDENT INNER JOIN DEPARTMENT
ON STUDENT.STUDENT_ID = DEPARTMENT.STUDENT_ID; 

# if you want only few columns
SELECT STUDENT.STUDENT_ID, STUDENT.FIRST_NAME, STUDENT.AGE, DEPARTMENT.DEPARTMENT_NAME FROM STUDENT 
INNER JOIN DEPARTMENT 
ON STUDENT.STUDENT_ID = DEPARTMENT.STUDENT_ID; 

#------------2. LEFT JOIN------------------------------------------------------------------------------------------------------------------
SELECT STUDENT.STUDENT_ID, STUDENT.FIRST_NAME, STUDENT.AGE, DEPARTMENT.DEPARTMENT_NAME FROM STUDENT 
LEFT JOIN DEPARTMENT 
ON STUDENT.STUDENT_ID = DEPARTMENT.STUDENT_ID; 

#------------3. RIGHT JOIN------------------------------------------------------------------------------------------------------------------
SELECT STUDENT.STUDENT_ID, STUDENT.FIRST_NAME, STUDENT.AGE, DEPARTMENT.DEPARTMENT_NAME FROM STUDENT 
RIGHT JOIN DEPARTMENT 
ON STUDENT.STUDENT_ID = DEPARTMENT.STUDENT_ID; 

#------------4. FULL JOIN------------------------------------------------------------------------------------------------------------------
SELECT STUDENT.STUDENT_ID, STUDENT.FIRST_NAME, STUDENT.AGE, DEPARTMENT.DEPARTMENT_NAME
FROM STUDENT
LEFT JOIN DEPARTMENT
ON STUDENT.STUDENT_ID = DEPARTMENT.STUDENT_ID

UNION

SELECT STUDENT.STUDENT_ID, STUDENT.FIRST_NAME, STUDENT.AGE, DEPARTMENT.DEPARTMENT_NAME
FROM STUDENT
RIGHT JOIN DEPARTMENT
ON STUDENT.STUDENT_ID = DEPARTMENT.STUDENT_ID;

#------------5. CROSS JOIN------------------------------------------------------------------------------------------------------------------
SELECT STUDENT.STUDENT_ID, STUDENT.FIRST_NAME, STUDENT.AGE, DEPARTMENT.DEPARTMENT_NAME
FROM STUDENT CROSS JOIN DEPARTMENT;

#------------6. NATURAL JOIN------------------------------------------------------------------------------------------------------------------
SELECT STUDENT.STUDENT_ID, STUDENT.FIRST_NAME, STUDENT.AGE, DEPARTMENT.DEPARTMENT_NAME
FROM STUDENT NATURAL JOIN DEPARTMENT;