/*
STORED PROCEDURES:
* The stored procedures are the prepared sql query that you can save so that the query can be reused over and over again.
*/
#--------------------------------------------------------------------------------------------------------------------------------------------
USE Learning;

# Method 1 : Without parameter

# You will be always using this, so create stored procedure
SELECT * FROM STUDENT;
# step 1 : Left, inside database you can see stored procedures, left click create stored procedure
# step 2 : Give the stored procedure name and inside write SELECT * FROM STUDENT; and click apply.

# Execute the stored procedure
call new_procedure;

# Method 2 : With input Parameter
/*
CREATE DEFINER=`root`@`localhost` PROCEDURE `new_procedure`(IN AGE INT)
BEGIN
SELECT * FROM STUDENT WHERE STUDENT.AGE = AGE;
END
*/
call new_procedure(29);

# Method 2 : With output Parameter
/*
CREATE DEFINER=`root`@`localhost` PROCEDURE `new_procedure`(OUT RECORDS INT)
BEGIN
SELECT COUNT(*) INTO RECORDS
FROM STUDENT WHERE STUDENT.AGE = 27;
END
*/
call new_procedure(@RECORDS);
SELECT @RECORDS AS TotalRecords;

# Method 3 : With Both input and output parameter
/*
CREATE DEFINER=`root`@`localhost` PROCEDURE `new_procedure`(INOUT RECORDS INT, IN AGE INT)
BEGIN
SELECT COUNT(*) INTO RECORDS
FROM STUDENT WHERE STUDENT.AGE = AGE;
END
*/
call new_procedure(@RECORDS,27);
SELECT @RECORDS AS TotalRecords;