CREATE DATABASE IF NOT EXISTS SQL_Practice;
USE SQL_Practice;

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Disease VARCHAR(50),
    BillAmount INT,
    Status VARCHAR(20),
    DischargeDate DATE
);

INSERT INTO Patients VALUES
(201, 'Arun', 25, 'Fever', 5000, 'Paid', '2026-12-10'),
(202, 'Priya', 45, 'Diabetes', 25000, 'Pending', NULL),
(203, 'Karthik', 60, 'Heart Disease', 85000, 'Pending', NULL),
(204, 'Divya', 32, 'Fever', 4500, 'Paid', '2026-12-12'),
(205, 'Ravi', 55, 'Diabetes', 35000, 'Paid', '2026-12-14'),
(206, 'Meena', 28, 'Asthma', 12000, 'Pending', NULL),
(207, 'Suresh', 65, 'Heart Disease', 95000, 'Paid', '2026-12-15'),
(208, 'Kavya', 19, 'Fever', 3000, 'Pending', NULL),
(209, 'Rajesh', 48, 'Asthma', 18000, 'Paid', '2026-12-16'),
(210, 'Anitha', 38, 'Diabetes', 28000, 'Pending', NULL);

SELECT * FROM Patients;

-- Q2(a)

SELECT *
FROM Patients
WHERE Age BETWEEN 25 AND 60
AND Disease IN ('Diabetes', 'Asthma')
AND Status = 'Pending'
AND DischargeDate IS NULL; 

-- Q2(b)

SELECT
    PatientName AS Patient,
    BillAmount AS Outstanding_Amount
FROM Patients
WHERE Status = 'Pending'
ORDER BY BillAmount DESC
LIMIT 3;

-- Q2(c)

SELECT
    SUM(BillAmount) AS Total_Pending_Bill,
    AVG(BillAmount) AS Average_Pending_Bill,
    MAX(BillAmount) AS Highest_Pending_Bill,
    COUNT(*) AS Total_Patients
FROM Patients
WHERE Status = 'Pending'
AND DischargeDate IS NULL;

-- Q2(d)

SELECT *
FROM Patients
WHERE PatientName LIKE '_a%'
AND Disease NOT IN ('Fever', 'Asthma')
ORDER BY Age DESC;

-- 2

SELECT *
FROM Patients
WHERE Age >= 60
AND Status = 'Pending'
AND DischargeDate IS NULL;

UPDATE Patients
SET BillAmount = BillAmount * 0.85
WHERE Age >= 60
AND Status = 'Pending'
AND DischargeDate IS NULL;

SELECT *
FROM Patients
WHERE Age >= 60
AND Status = 'Pending'
AND DischargeDate IS NULL;
--
INSERT INTO Patients
VALUES (211, 'Nandhini', 42, 'Diabetes', 32000, 'Pending', NULL);

SELECT *
FROM Patients
WHERE Status = 'Pending'
ORDER BY BillAmount DESC;

