--Student ID 67040249101
--Student Name Thanwa Phanetram

-- *********แบบฝึกหัด Basic Query #1 ***************
--1. แสดงข้อมูลสินค้า 10 รายการแรก
SELECT top 10 * FROM Products

--2. จงแสดงข้อมูล รหัสพนักงาน ชื่อ นามสกุล ของพนักงานทุกคน
SELECT EmployeeID,FirstName,LastName
FROM Employees

--3. แสดงรหัสพนักงาน ชื่อและนามสกุลต่อกัน อายุ ของพนักงานแต่ละคน
SELECT EmployeeID,FirstName +'  '+ LastName as Employeename, YEAR(getdate()) - YEAR(BirthDate) as age
FROM Employees

/*4. แสดงข้อมูลรหัสสินค้า ชื่อสินค้า ราคาต่อหน่วย จำนวนคงเหลือ รหัสประเภทสินค้า
จัดเรียงข้อมูลตามรหัสประเภทสินค้า จากน้อยไปหามาก และจำนวนคงเหลือจากมากไปหาน้อย */
SELECT ProductID ,ProductName, UnitPrice, UnitsInStock, CategoryID 
FROM Products
ORDER BY CategoryID ASC, UnitsInStock DESC

--5. แสดงจำนวนรายการสินค้าที่จัดอยู่ในประเภทสินค้ารหัส 1
select count(*) as จำนวน from Products where CategoryID=1

--6. แสดงจำนวนลูกค้าที่อยู่ในประเทศสหรัฐอเมริกา
SELECT COUNT(*) as จำนวน FROM Customers WHERE Country='USA'

--7. แสดงจำนวนใบสั่งซื้อที่จัดส่งไปยังประเทศฝรั่งเศส ในปี 1997
SELECT COUNT(*) as จำนวน
FROM Orders 
WHERE ShipCountry='France' ASD YEAR(OrderDate)='1997'

--8. แสดงราคาต่อหน่วยของสินค้าที่แพงสุด และถูกที่สุด
SELECT MAX(UnitPrice) แพงสุด, MIN(UnitPrice) ถูกที่สุด FROM Products

--9. จงแสดงอายุของพนักงานที่มากสุดและอายุน้อยสุด
SELECT MAX(YEAR(getdate()) - YEAR(BirthDate)) as maxAge, MIN(YEAR(getdate()) - YEAR(BirthDate)) as minAge 
FROM Employees

--10. แสดงรหัสสินค้า ราคาต่อหน่วย จำนวนที่ซื้อ ราคารวม ของรายการสั่งซื้อที่อยู่ในใบสั่งซื้อหมายเลข10248
SELECT ProductID, UnitPrice, Quantity, (UnitPrice * Quantity) as SumPrice
FROM [Order Details]
WHERE OrderID=10248

--11. แสดงยอดสั่งซื้อรวมของใบสั่งซื้อหมายเลข 10248
SELECT sum(UnitPrice * Quantity) as total
FROM [Order Details]
WHERE OrderID=10248

--12. แสดงอายุเฉลี่ยของพนักงาน
SELECt AVG(YEAR(getdate()) - YEAR(BirthDate)) as avgAge
FROM Employees

--13. แสดงรหัสประเภทสินค้าและจำนวนรายการสินค้าในแต่ละประเภท
SELECT CategoryID, COUNT(ProductID) as num FROM Products
GROUP BY CategoryID

/*14. แสดงรหัสประเภทสินค้าและจำนวนรายการสินค้าในแต่ละประเภท 
เฉพาะประเภทสินค้าที่มีรายการสินค้าอยู่ในประเภทนั้น 10 รายการขึ้นไป */
SELECT CategoryID, COUNT(*) as num
FROM Products
WHERE UnitsInStock >= 10
GROUP BY CategoryID

--15. แสดงชื่อประเทศและจำนวนลูกค้าที่อยู่ในแต่ละประเทศ เฉพาะประเทศที่มีลูกค้าไม่ถึง 5 ราย
SELECt Country, COUNT(*) as num
FROM Customers
GROUP BY Country
HAVING COUNT(*) < 5

/*16. แสดงรหัสใบสั่งซื้อและยอดสั่งซื้อรวมในแต่ละใบสั่งซื้อ เฉพาะใบสั่งซื้อที่มียอดสั่งซื้อรวมเกิน $10000
จัดเรียงข้อมูลตามยอดสั่งซื้อรวมจากมากไปหาน้อย */
SELECT OrderID, sum(OrderID) as total
FROM [Order Details]
GROUP BY OrderID
HAVING sum(OrderID) > 10000
ORDER BY total DESC

