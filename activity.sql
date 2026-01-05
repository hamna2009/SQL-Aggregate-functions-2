CREATE TABLE Employees(
Name TEXT,
Salary REAL,
Department_id INT,
Rank TEXT
);

INSERT INTO Employees(Name, Salary, Department_id, Rank)
VALUES ("Amna", 30.89, 001122, "Manager"),
("Aliya", 50.71, 001133, "Director"), 
("Eman", 300.00, 001144, "CEO"),
("Sara", 200.99, 001133, "Senior_Director"),
("Minahil", 100, 001122, "Software_dev");

--Overall total salary in company
SELECT SUM(Salary) AS Total_salary
FROM Employees;

--Overall average salary
SELECT AVG(Salary)
FROM Employees;

--Number of employees in company
SELECT COUNT(Name) AS Num_Employees
FROM Employees;

--Number of departments in company
SELECT COUNT(DISTINCT Department_id) AS Num_Departments
FROM Employees; 

--Overall minimum salary in company
SELECT MIN(SALARY) FROM Employees;

--Overall maximum salary in company
SELECT MAX(Salary) FROM Employees;

--Minimum and maxmuum salary from each department
SELECT Department_id, MIN(Salary), MAX(Salary) FROM Employees
GROUP BY Department_id;

--Number of employees in each department
SELECT Department_id, COUNT(Name) AS Num_Employees 
FROM Employees
GROUP BY Department_id;

