-- Drop table if it exists
DROP TABLE IF EXISTS Employees;

-- Create Employees table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary INT
);

-- Insert sample data
INSERT INTO Employees (EmpID, EmpName, DeptID, Salary) VALUES
(1, 'John', 10, 5000),
(2, 'Mary', 20, 6000),
(3, 'Alex', 10, 7000),
(4, 'Sara', 20, 5500);

-- Drop table if it exists
DROP TABLE IF EXISTS Departments;

-- Create Departments table
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

-- Insert sample data
INSERT INTO Departments (DeptID, DeptName) VALUES
(10, 'HR'),
(20, 'IT');

SELECT * FROM Employees;
SELECT * FROM Departments;
# -----------------------------------------
# 1. Find the employee(s) who earn the highest salary using a subquery.
SELECT EmpName from Employees
WHERE Salary = ( SELECT MAX(Salary) from Employees);
#------------------------------------------
#2. Find employees who earn more than the average salary using a subquery.
SELECT EmpID from Employees
WHERE Salary > (SELECT AVG(Salary) from Employees);
#------------------------------------------
#3.Find employees who work in the HR department using a subquery.
SELECT EmpName from Employees
WHERE DeptID = (SELECT DeptID FROM Departments WHERE DeptName = 'HR');
#------------------------------------------
 # 4. Find employees who work in either HR or IT departments using a subquery with IN.
 SELECT EmpName from Employees 
 WHERE DeptID IN (SELECT DeptID from Departments WHERE DeptName IN ('HR','IT'));
#------------------------------------------
 # 5. Find employees who do NOT work in the HR department using a subquery with NOT IN.
 SELECT EmpName from Employees 
 WHERE DeptID NOT IN (SELECT DeptID FROM Departments WHERE DeptName = 'HR');
#------------------------------------------
# 6. For each employee, show their name and the name of their department using a subquery in the SELECT clause.
  SELECT Employees.EmpName , Departments.DeptName FROM Employees
  LEFT JOIN Departments ON Employees.DeptID = Departments.DeptID;
#------------------------------------------
# 7. Find employees who belong to a department that exists in the Departments table using EXISTS.

#------------------------------------------
# 8. Find employees whose salary is greater than the average salary of their own department.
SELECT EmpName, Salary FROM Employees e
WHERE SALARY > ( SELECT AVG(SALARY) FROM Employees WHERE DeptID = e.DeptID);
#------------------------------------------
# 9. find the names of employees who work in the ‘IT’ department and earn more than the average salary of their department.
SELECT EmpName, Salary from Employees 
WHERE Salary > (SELECT AVG(Salary) FROM Employees LEFT JOIN Departments ON Employees.DeptID = Departments.DeptID
WHERE DeptName = 'IT');
#------------------------------------------
# 10. Find the highest salary in each department and display DeptName and HighestSalary.
SELECT MAX(Employees.Salary) AS Highest_Salary , Departments.DeptName FROM Employees LEFT JOIN Departments ON Employees.DeptID = Departments.DeptID
GROUP BY DeptName;
#------------------------------------------