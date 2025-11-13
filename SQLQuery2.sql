--Student ID 67040249101
--Student Name Thanwa Phanetram

-- *********แบบฝึกหัด Basic Query #2 ***************
 
 --1. จงแสดงรหัสสินค้า ชื่อสินค้า ราคาต่อหน่วย เฉพาะสินค้าประเภท Seafood
 --แบบ Product
 SELECT p.ProductID, p.ProductName, p.UnitPrice
 FROM Products p, Categories c
 WHERE p.CategoryID=c.CategoryID 
	 AND c.CategoryName='Seafood'
 
--แบบ Join
SELECT p.ProductID, p.ProductName, p.UnitPrice
FROM Products p JOIN Categories c ON p.CategoryID=c.CategoryID
WHERE c.CategoryName='Seafood'

---------------------------------------------------------------------
--2.จงแสดงชื่อบริษัทลูกค้า ประเทศที่ลูกค้าอยู่ และจำนวนใบสั่งซื้อที่ลูกค้านั้น ๆ ที่รายการสั่งซื้อในปี 1997
--แบบ Product
SELECT c.CompanyName, c.Country, COUNT(*) as num
FROM Customers c, Orders o
WHERE c.CustomerID=o.CustomerID 
	 AND YEAR(o.OrderDate) = '1997'
GROUP BY c.CompanyName, c.Country

--แบบ Join
SELECT c.CompanyName, c.Country, COUNT(*) as num
FROM Customers c JOIN Orders o ON c.CustomerID=o.CustomerID
WHERE YEAR(o.OrderDate) = '1997'

---------------------------------------------------------------------
--3. จงแสดงรหัสสินค้า ชื่อสินค้า ราคาต่อหน่วย ชื่อบริษัทและประเทศที่จัดจำหน่ายสินค้านั้น ๆ
--แบบ Product
SELECT p.ProductID, p.ProductName, p.UnitPrice, s.CompanyName, s.Country
FROM Products p, Suppliers s
WHERE p.SupplierID=s.SupplierID

--แบบ Join
SELECT p.ProductID, p.ProductName, p.UnitPrice, s.CompanyName, s.Country
FROM Products p JOIN Suppliers s ON p.SupplierID=s.SupplierID

---------------------------------------------------------------------
--4. ชื่อ-นามสกุลของพนักงานขาย ตำแหน่งงาน และจำนวนใบสั่งซื้อที่แต่ละคนเป็นผู้ทำรายการขาย 
--เฉพาะที่ทำรายการขายช่วงเดือนมกราคม-เมษายน ปี 1997 และแสดงเฉพาะพนักงานที่ทำรายการขายมากกว่า 10 ใบสั่งซื้อ 
--แบบ Product
SELECT e.FirstName +SPACE(3)+ e.LastName as EName, e.Title, COUNT(*) as num
FROM Employees e, Orders o
WHERE e.EmployeeID=o.EmployeeID 
	 AND o.OrderDate BETWEEN '1997-01-01' AND '1997-04-30'
GROUP BY e.FirstName, e.LastName, e.Title
HAVING COUNT(*) > 10

--แบบ Join
SELECT e.FirstName +SPACE(3)+ e.LastName as EName, e.Title, COUNT(*) as num
FROM Employees e JOIN Orders o ON e.EmployeeID=o.EmployeeID
WHERE o.OrderDate BETWEEN '1997-01-01' AND '1997-04-30'
GROUP BY e.FirstName, e.LastName, e.Title
HAVING COUNT(*) > 10

---------------------------------------------------------------------
--5.จงแสดงรหัสสินค้า ชื่อสินค้า ยอดขายรวม(ไม่คิดส่วนลด) ของสินค้าแต่ละชนิด
--แบบ Product
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.UnitPrice * od.Quantity),2) as Total
FROM Products p, [Order Details] od
WHERE p.ProductID=od.ProductID
GROUP BY p.ProductID, p.ProductName

--แบบ Join
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.UnitPrice * od.Quantity),2) as Total
FROM Products p JOIN [Order Details] od ON p.ProductID=od.ProductID
GROUP BY p.ProductID, p.ProductName

---------------------------------------------------------------------
/*6.จงแสดงรหัสบริษัทจัดส่ง ชื่อบริษัทจัดส่ง จำนวนใบสั่งซื้อที่จัดส่งไปยังประเทศสหรัฐอเมริกา, 
อิตาลี, สหราชอาณาจักร, แคนาดา ในเดือนมกราคม-สิงหาคม ปี 1997 */
--แบบ Product
SELECT s.ShipperID, s.CompanyName, COUNT(*) as num
FROM Orders o, Shippers s
WHERE o.ShipVia=s.ShipperID 
	  AND (o.ShipCountry IN ('USA', 'Italy', 'UK', 'Canada'))
	  AND (o.OrderDate BETWEEN '1997-01-01' AND '1997-08-31')
GROUP BY s.ShipperID, s.CompanyName

--แบบ Join
SELECT s.ShipperID, s.CompanyName, COUNT(*) as num
FROM Orders o JOIN Shippers s ON o.ShipVia=s.ShipperID
WHERE (o.ShipCountry IN ('USA', 'Italy', 'UK', 'Canada')) 
	AND (o.OrderDate BETWEEN '1997-01-01' AND '1997-08-31')
GROUP BY s.ShipperID, s.CompanyName

---------------------------------------------------------------------
-- *** 3 ตาราง ****
/*7 : จงแสดงเลขเดือน ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) เฉพาะรายการสั่งซื้อที่ทำรายการขายในปี 1996 
และจัดส่งไปยังประเทศสหราชอาณาจักร,เบลเยี่ยม, โปรตุเกส */
--แบบ Product
SELECT o.OrderDate, ROUND(SUM(od.UnitPrice * od.Quantity),2) as Total
FROM [Order Details] od, Orders o, Shippers s
WHERE (od.OrderID=o.OrderID 
	AND o.ShipVia=s.ShipperID) 
	AND YEAR(o.OrderDate)='1996' 
	AND o.ShipCountry IN ('UK', 'Belgium', 'Portugal')
GROUP BY o.OrderDate

--แบบ Join
SELECT o.OrderDate, ROUND(SUM(od.UnitPrice * od.Quantity),2) as Total
FROM [Order Details] od JOIN Orders o ON od.OrderID=o.OrderID
						JOIN Shippers s ON o.ShipVia=s.ShipperID
WHERE YEAR(o.OrderDate)='1996' AND o.ShipCountry IN ('UK', 'Belgium', 'Portugal')
GROUP BY o.OrderDate

--------------------------------------------------------------------------------

/*8 : จงแสดงข้อมูลรหัสลูกค้า ชื่อบริษัทลูกค้า และยอดรวม(ไม่คิดส่วนลด) เฉพาะใบสั่งซื้อที่ทำรายการสั่งซื้อในเดือน มค. ปี 1997 
จัดเรียงข้อมูลตามยอดสั่งซื้อมากไปหาน้อย*/
--แบบ Product
SELECT c.CustomerID, c.CompanyName, SUM(od.UnitPrice * od.Quantity) as Total
FROM Customers c, Orders o, [Order Details] od
WHERE (c.CustomerID=o.CustomerID AND o.OrderID=od.OrderID)
	  AND (o.OrderDate BETWEEN '1997-01-01' AND '1997-01-31')
GROUP BY c.CustomerID,c.CompanyName
ORDER BY Total DESC

--แบบ Join
SELECT c.CustomerID, c.CompanyName, SUM(od.UnitPrice * od.Quantity) as Total
FROM Customers c JOIN Orders o ON c.CustomerID=o.CustomerID
				 JOIN [Order Details] od ON o.OrderID=od.OrderID
WHERE (o.OrderDate BETWEEN '1997-01-01' AND '1997-01-31')
GROUP BY c.CustomerID,c.CompanyName
ORDER BY Total DESC

---------------------------------------------------------------------------------

/*9 : จงแสดงรหัสผู้จัดส่ง ชื่อบริษัทผู้จัดส่ง ยอดรวมค่าจัดส่ง เฉพาะรายการสั่งซื้อที่ Nancy Davolio เป็นผู้ทำรายการขาย*/
--แบบ Product
SELECT s.ShipperID, s.CompanyName, SUM(o.Freight) as Total
FROM Shippers s, Orders o, Employees e
WHERE s.ShipperID=o.ShipVia AND o.EmployeeID=e.EmployeeID
	  AND (e.FirstName='Nancy' AND e.LastName='Davolio')
GROUP BY s.ShipperID, s.CompanyName

--แบบ Join
SELECT s.ShipperID, s.CompanyName, SUM(o.Freight) as Total
FROM Shippers s JOIN Orders o ON s.ShipperID=o.ShipVia 
				JOIN Employees e ON o.EmployeeID=e.EmployeeID
WHERE e.FirstName='Nancy' 
	AND e.LastName='Davolio'
GROUP BY s.ShipperID, s.CompanyName

---------------------------------------------------------------------------------
/*10 : จงแสดงข้อมูลรหัสใบสั่งซื้อ วันที่สั่งซื้อ รหัสลูกค้าที่สั่งซื้อ ประเทศที่จัดส่ง จำนวนที่สั่งซื้อทั้งหมด ของสินค้าชื่อ Tofu ในช่วงปี 1997*/
--แบบ Product
SELECT o.OrderID, o.OrderDate, o.CustomerID, o.ShipCountry, SUM(od.Quantity) as num
FROM Products p, [Order Details] od, Orders o
WHERE p.ProductID=od.ProductID 
	AND od.OrderID=o.OrderID
	AND (p.ProductName='Tofu' 
	AND YEAR(o.OrderDate)='1997')
GROUP BY o.OrderID, o.OrderDate, o.CustomerID, o.ShipCountry

--แบบ Join
SELECT o.OrderID, o.OrderDate, o.CustomerID, o.ShipCountry, SUM(od.Quantity) as num
FROM Products p JOIN [Order Details] od ON p.ProductID=od.ProductID 
				JOIN Orders o ON od.OrderID=o.OrderID
WHERE p.ProductName='Tofu' 
	AND YEAR(o.OrderDate)='1997'
GROUP BY o.OrderID, o.OrderDate, o.CustomerID, o.ShipCountry

-----------------------------------------------------------------------------
/*11 : จงแสดงข้อมูลรหัสสินค้า ชื่อสินค้า ยอดขายรวม(ไม่คิดส่วนลด) ของสินค้าแต่ละรายการเฉพาะที่มีการสั่งซื้อในเดือน มค.-สค. ปี 1997*/
--แบบ Product
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.UnitPrice * od.Quantity),2) as Total
FROM Products p, [Order Details] od, Orders o
WHERE p.ProductID=od.ProductID 
	AND od.OrderID=o.OrderID
	AND (o.OrderDate BETWEEN '1997-01-01' AND '1997-08-31')
GROUP BY p.ProductID, p.ProductName

--แบบ Join
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.UnitPrice * od.Quantity),2) as Total
FROM Products p JOIN [Order Details] od ON p.ProductID=od.ProductID 
				JOIN Orders o ON od.OrderID=o.OrderID
WHERE o.OrderDate BETWEEN '1997-01-01' AND '1997-08-31'
GROUP BY p.ProductID, p.ProductName

-----------------------------------------------------------------------------
-- *** 4 ตาราง ****
/*12 : จงแสดงข้อมูลรหัสประเภทสินค้า ชื่อประเภทสินค้า ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) เฉพาะที่มีการจัดส่งไปประเทศสหรัฐอเมริกา ในปี 1997*/
--แบบ Product
SELECT c.CategoryID, c.CategoryName, ROUND(SUM(od.UnitPrice * od.Quantity),2) as Total
FROM Categories c, Products p, [Order Details] od, Orders o
WHERE (c.CategoryID=p.CategoryID 
	AND p.ProductID=od.ProductID 
	AND od.OrderID=o.OrderID)
	AND o.ShipCountry='USA' AND YEAR(o.OrderDate)='1997'
GROUP BY c.CategoryID, c.CategoryName 

--แบบ Join
SELECT c.CategoryID, c.CategoryName, ROUND(SUM(od.UnitPrice * od.Quantity),2) as Total
FROM Categories c JOIN Products p ON c.CategoryID=p.CategoryID 
				  JOIN [Order Details] od ON p.ProductID=od.ProductID 
				  JOIN Orders o ON od.OrderID=o.OrderID
WHERE o.ShipCountry='USA' 
	AND YEAR(o.OrderDate)='1997'
GROUP BY c.CategoryID, c.CategoryName 

----------------------------------------------------------------------------
/*13 : จงแสดงรหัสพนักงาน ชื่อและนามสกุล(แสดงในคอลัมน์เดียวกัน) ยอดขายรวมของพนักงานแต่ละคน เฉพาะรายการขายที่จัดส่งโดยบริษัท Speedy Express 
ไปยังประเทศสหรัฐอเมริกา และทำการสั่งซื้อในปี 1997 */
--แบบ Product
SELECT 
	e.EmployeeID, e.FirstName +'  '+ e.LastName as Ename,
	ROUND(SUM(od.Quantity * od.Quantity - (1-od.Discount)),2) as sumTotal
FROM Employees e, Orders o, [Order Details] od, Shippers s
WHERE (e.EmployeeID=o.EmployeeID 
	AND o.OrderID=od.OrderID 
	AND o.ShipVia=s.ShipperID)
	AND (s.CompanyName='Speedy Express' 
	AND ShipCountry='USA' 
	AND YEAR(o.OrderDate)='1997') 
GROUP BY e.EmployeeID, e.FirstName, e.LastName

--แบบ Join
SELECT 
	e.EmployeeID, e.FirstName +'  '+ e.LastName as Ename, 
	ROUND(SUM(od.Quantity * od.Quantity - (1-od.Discount)),2) as sumTotal
FROM Employees e JOIN Orders o ON e.EmployeeID=o.EmployeeID 
				 JOIN [Order Details] od ON o.OrderID=od.OrderID 
				 JOIN Shippers s ON o.ShipVia=s.ShipperID
WHERE s.CompanyName='Speedy Express' 
	AND ShipCountry='USA' 
	AND YEAR(o.OrderDate)='1997'
GROUP BY e.EmployeeID, e.FirstName, e.LastName

--------------------------------------------------------------------------
/*14 : จงแสดงรหัสสินค้า ชื่อสินค้า ยอดขายรวม เฉพาะสินค้าที่นำมาจัดจำหน่ายจากประเทศญี่ปุ่น และมีการสั่งซื้อในปี 1997 และจัดส่งไปยังประเทศสหรัฐอเมริกา */
--แบบ Product
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.Quantity * od.Quantity - (1-od.Discount)),2) as total
FROM Products p, Suppliers s, [Order Details] od, Orders o
WHERE (p.SupplierID=s.SupplierID 
	AND p.ProductID=od.ProductID 
	AND od.OrderID=o.OrderID)
	AND (s.Country='Japan' 
	AND YEAR(o.OrderDate)='1997' 
	AND o.ShipCountry='USA')
GROUP BY p.ProductID, p.ProductName

--แบบ Join
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.Quantity * od.Quantity - (1-od.Discount)),2) as total
FROM Products p JOIN Suppliers s ON p.SupplierID=s.SupplierID 
				JOIN [Order Details] od ON p.ProductID=od.ProductID
				JOIN Orders o ON od.OrderID=o.OrderID
WHERE s.Country='Japan' 
	AND YEAR(o.OrderDate)='1997' 
	AND o.ShipCountry='USA'
GROUP BY p.ProductID, p.ProductName

----------------------------------------------------------------------------
-- *** 5 ตาราง ***
/*15 : จงแสดงรหัสลูกค้า ชื่อบริษัทลูกค้า ยอดสั่งซื้อรวมของการสั่งซื้อสินค้าประเภท Beverages ของลูกค้าแต่ละบริษัท  และสั่งซื้อในปี 1997 จัดเรียงตามยอดสั่งซื้อจากมากไปหาน้อย*/
--แบบ Product
SELECT c.CustomerID, c.CompanyName, ROUND(SUM(od.Quantity * od.Quantity - (1-od.Discount)),2) as sumtotal
FROM Customers c, Orders o, [Order Details] od, Products p, Categories ca
WHERE (c.CustomerID=o.CustomerID 
	AND o.OrderID=od.OrderID 
	AND od.ProductID=p.ProductID 
	AND p.CategoryID=ca.CategoryID)
	AND (ca.CategoryName='Beverages' 
	AND YEAR(o.OrderDate)='1997')
GROUP BY c.CustomerID, c.CompanyName
ORDER BY sumTotal DESC

--แบบ Join
SELECT c.CustomerID, c.CompanyName, ROUND(SUM(od.Quantity * od.Quantity - (1-od.Discount)),2) as sumtotal
FROM Customers c JOIN Orders o ON c.CustomerID=o.CustomerID
				 JOIN [Order Details] od ON o.OrderID=od.OrderID  
				 JOIN Products p ON od.ProductID=p.ProductID  
				 JOIN Categories ca ON p.CategoryID=ca.CategoryID
WHERE ca.CategoryName='Beverages' 
	AND YEAR(o.OrderDate)='1997'
GROUP BY c.CustomerID, c.CompanyName
ORDER BY sumTotal DESC

---------------------------------------------------------------------------
/*16 : จงแสดงรหัสผู้จัดส่ง ชื่อบริษัทที่จัดส่ง จำนวนใบสั่งซื้อที่จัดส่งสินค้าประเภท Seafood ไปยังประเทศสหรัฐอเมริกา ในปี 1997 */
--แบบ Product
SELECT s.ShipperID, s.CompanyName, COUNT(*) as num
FROM Shippers s, Orders o, [Order Details] od, Products p, Categories ca
WHERE (s.ShipperID=o.ShipVia 
	AND o.OrderID=od.OrderID 
	AND od.ProductID=p.ProductID 
	AND p.CategoryID=ca.CategoryID)
	AND (ca.CategoryName='Seafood' 
	AND o.ShipCountry='USA' 
	AND YEAR(o.OrderDate)='1997')
GROUP BY s.ShipperID, s.CompanyName

--แบบ Join
SELECT s.ShipperID, s.CompanyName, COUNT(*) as num
FROM Shippers s JOIN Orders o ON s.ShipperID=o.ShipVia
				JOIN [Order Details] od ON o.OrderID=od.OrderID  
				JOIN Products p ON od.ProductID=p.ProductID 
				JOIN Categories ca ON p.CategoryID=ca.CategoryID
WHERE ca.CategoryName='Seafood' 
	AND o.ShipCountry='USA' 
	AND YEAR(o.OrderDate)='1997'
GROUP BY s.ShipperID, s.CompanyName

---------------------------------------------------------------------------
-- *** 6 ตาราง ***
/*17 : จงแสดงรหัสประเภทสินค้า ชื่อประเภท ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) ที่ทำรายการขายโดย Margaret Peacock ในปี 1997 
และสั่งซื้อโดยลูกค้าที่อาศัยอยู่ในประเทศสหรัฐอเมริกา สหราชอาณาจักร แคนาดา */

--แบบ Product
SELECT c.CategoryID, c.CategoryName, ROUND(SUM(od.Quantity * od.Quantity),2) as sumtotal
FROM Categories c, Products p, [Order Details] od, Orders o, Customers cu, Employees e
WHERE (c.CategoryID=p.CategoryID
	AND p.ProductID=od.ProductID
	AND od.OrderID=o.OrderID
	AND o.CustomerID=cu.CustomerID
	AND o.EmployeeID=e.EmployeeID)
	AND (e.FirstName='Margaret' 
	AND e.LastName='Peacock' 
	AND YEAR(o.OrderDate)='1997' 
	AND cu.Country IN ('USA','UK','Canada'))
GROUP BY c.CategoryID, c.CategoryName

--แบบ Join
SELECT c.CategoryID, c.CategoryName, ROUND(SUM(od.Quantity * od.Quantity),2) as sumtotal
FROM Categories c JOIN Products p ON c.CategoryID=p.CategoryID 
				  JOIN [Order Details] od ON p.ProductID=od.ProductID 
				  JOIN Orders o ON od.OrderID=o.OrderID 
				  JOIN Customers cu ON o.CustomerID=cu.CustomerID 
				  JOIN Employees e On o.EmployeeID=e.EmployeeID
WHERE e.FirstName='Margaret' 
	AND e.LastName='Peacock' 
	AND YEAR(o.OrderDate)='1997' 
	AND cu.Country IN ('USA','UK','Canada')
GROUP BY c.CategoryID, c.CategoryName

---------------------------------------------------------------------------
/*18 : จงแสดงรหัสสินค้า ชื่อสินค้า ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) ของสินค้าที่จัดจำหน่ายโดยบริษัทที่อยู่ประเทศสหรัฐอเมริกา ที่มีการสั่งซื้อในปี 1997 
จากลูกค้าที่อาศัยอยู่ในประเทศสหรัฐอเมริกา และทำการขายโดยพนักงานที่อาศัยอยู่ในประเทศสหรัฐอเมริกา */

--แบบ Productt
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.Quantity * od.Quantity),2) as sumtotal
FROM Products p, Suppliers s, [Order Details] od, Orders o, Employees e, Customers c
WHERE (p.SupplierID=s.SupplierID
	AND p.ProductID=od.ProductID
	AND od.OrderID=o.OrderID
	AND o.EmployeeID=e.EmployeeID
	AND o.CustomerID=c.CustomerID)
	AND (s.Country='USA'
	AND YEAR(o.OrderDate)='1997' 
	AND c.Country='USA'
	AND e.Country='USA')
GROUP BY p.ProductID, p.ProductName

--แบบ Join
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.Quantity * od.Quantity),2) as sumtotal
FROM Products p JOIN Suppliers s ON p.SupplierID=s.SupplierID 
				JOIN [Order Details] od ON p.ProductID=od.ProductID 
				JOIN Orders o ON od.OrderID=o.OrderID 
				JOIN Employees e ON o.EmployeeID=e.EmployeeID
				JOIN Customers c ON o.CustomerID=c.CustomerID
WHERE s.Country='USA'
	AND YEAR(o.OrderDate)='1997' 
	AND c.Country='USA'
	AND e.Country='USA'
GROUP BY p.ProductID, p.ProductName


---------------------------------------------------------------------------

