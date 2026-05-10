
CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);


CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2)
);


INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');

INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00); 

CREATE VIEW Department_Revenue_View AS
SELECT de.Dept_name AS 'Ten Khoa' ,
		COUNT(DISTINCT i.Patient_ID) 'Tong So benh nhan', 
        SUM(i.Amount) AS 'Tong doanh thu' 
FROM Departments de 
LEFT JOIN Invoices i ON de.Dept_ID = i.Dept_ID 
GROUP BY de.Dept_ID ,de.Dept_Name ;   

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View 
SET `Tổng doanh thu` = 5000.00 
WHERE `Tên Khoa` = 'Nội';