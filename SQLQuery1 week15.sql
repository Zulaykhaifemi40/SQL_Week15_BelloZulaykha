select *
FROM EmployeeSalary

--Subquiry in Select

Select EmployeeID, Salary, (select AVG (Salary) From EmployeeSalary) as AllAvgSalary
From EmployeeSalary 

--Subquiry in Where

Select EmployeeID, JobTitle, Salary  
	From EmployeeSalary
	where EmployeeID in (
		Select EmployeeID
		from EmployeeDemographics
		where Age > 25)

		--RANK FUNCTION

Select EmployeeID, Jobtitle, Salary, RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
	FROM EmployeeSalary

	--index








