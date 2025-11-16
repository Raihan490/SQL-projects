/**  Write a query to select the first name and last name of all employees from the Person.Person table.**/
Select FirstName AS 'First Name', LastName AS 'Last Name'
From Person.Person
/** Write a query to find all products from the Production.Product table that have a list price greater than $100.**/
Select Name AS 'Product Name', ListPrice
From Production.Product 
Where ListPrice > '100'
/**Write a query to select the name and list price of all products from the Production.Product table and sort them by list price in descending order.**/
Select Name, ListPrice
From Production.Product 
Order By ListPrice DESC
/**Write a query to list the first name, last name, and job title of all employees by joining the Person.Person and HumanResources.Employee tables.**/
Select PP.FirstName AS 'First Name' , PP.LastName AS 'Last Name', HE.JobTitle AS 'Job Title'
From Person.Person PP
Inner Join HumanResources.Employee HE
ON PP.BusinessEntityID = HE.BusinessEntityID
/** Write a query to find the total number of products in each product category from the Production.Product and Production.ProductCategory tables.**/
Select PC.Name,     COUNT(PP.Name) AS NameCount
From Production.Product PP
INNER JOIN Production.ProductSubcategory PS
On PP.ProductSubcategoryID = Ps.ProductSubcategoryID
Inner Join Production.ProductCategory PC
On PC.ProductCategoryID = PS.ProductCategoryID
Group By PC.Name
/**  Write a query to list the product subcategories and the average list price of products in each subcategory from the Production.Product and
Production.ProductSubcategory tables, but only include subcategories where the average list price is greater than $50.**/
Select 
PS.Name, AVG(PP.ListPrice) As 'Average List Price'
From Production.Product PP
Inner Join Production.ProductSubcategory PS
On PP.ProductSubcategoryID = PS.ProductSubcategoryID
Group By  PS.Name
Having AVG(PP.ListPrice)  > 50
/**Write a query to list the product subcategories and the Total and average list price of products in each subcategory from the 
Production.Product and Production.ProductSubcategory tables, but only include subcategories where the average list price is greater than $1500.**/
Select PS.Name, 
AVG(PP.ListPrice) AS 'Average List Price', 
SUM(PP.ListPrice) AS 'Total List Price'
From Production.Product PP
Inner Join Production.ProductSubcategory PS
ON PP.ProductSubcategoryID = PS.ProductSubcategoryID
Where PS.Name Like '%Bikes%'
Group By PS.Name
Having  AVG(PP.ListPrice) >1500  OR Sum(PP.ListPrice)>55000
Order By SUM(PP.ListPrice) DESC
