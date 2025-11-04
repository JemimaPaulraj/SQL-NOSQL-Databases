/*
FUNCTIONS & CLAUSES:
Functions & Clauses Make queries powerful and flexible. 
1. Aggregate Functions: COUNT(), SUM(), AVG(), MAX(), MIN()
2. String Functions : CONCAT(), UPPER(), LOWER(), LENGTH()
3. Date Functions: NOW(), CURDATE(), YEAR(), MONTH()
4. Clauses: WHERE, GROUP BY, HAVING, ORDER BY, LIMIT

Note:
WHERE - Before Grouping
HAVING - After Grouping
*/
USE Learning;
SELECT * FROM STUDENT;
#--------------1. Aggregate Functions------------------------------------------------------------------------------------------------------

# 1. COUNT() - Count No of rows.
SELECT COUNT(*) FROM STUDENT;

# 2. SUM() - Adds up the number.
SELECT SUM(AGE) FROM STUDENT;

# 3. AVG() - Finds Average
SELECT AVG(AGE) FROM STUDENT;

# 4. MAX() - Find biggest number
SELECT MAX(AGE) FROM STUDENT;

# 5. MIN() - Find Smallest Number
SELECT MIN(AGE) FROM STUDENT;

#--------------2. String Functions------------------------------------------------------------------------------------------------------
# Works on VARCHAR only.

# 1. CONCAT() - Join Strings
SELECT CONCAT(FIRST_NAME,' ',LAST_NAME) AS NAME FROM STUDENT;

# 2. UPPER() - Converts to Upper case
SELECT UPPER(FIRST_NAME) FROM STUDENT;

# 3. LOWER() - Converts to lower case
SELECT LOWER(FIRST_NAME) FROM STUDENT;

# 4. LENGTH() - Counts Characters
SELECT LENGTH(FIRST_NAME) FROM STUDENT;

#--------------3. DATE Functions------------------------------------------------------------------------------------------------------

# 1. NOW() - Current Date and Time
SELECT NOW();

# 2. CURDATE() - Current Date Only
SELECT CURDATE();

# 3. YEAR() - Extracts year
SELECT YEAR(NOW());

# 4. Month() - Extracts Month
SELECT MONTH(NOW());

#--------------4. SQL CLAUSES------------------------------------------------------------------------------------------------------
# Clauses control how data is filtered, grouped, or sorted.

# 1. WHERE - Filters rows before grouping
SELECT * FROM STUDENT
WHERE AGE>26;

# 2. GROUP BY - 
/*
* Groups rows by a column , usually used with aggregate functions.
* Broupby takes similar items from the list and combines them into groups, then performs calculations like adding or counting for each group.
*/
SELECT JOB, COUNT(*) FROM STUDENT
GROUP BY JOB;

# 3. HAVING - Filters rows after grouping.
SELECT JOB, COUNT(*) FROM STUDENT
GROUP BY JOB
HAVING COUNT(*) > 1;

# 4. ORDER BY - Sorts the result either by asc or desc
SELECT * FROM STUDENT ORDER BY AGE DESC;
SELECT * FROM STUDENT ORDER BY AGE ASC;

# 5. LIMIT - Restricts number of rows shown
SELECT * FROM STUDENT LIMIT 2;