CREATE DATABASE BarwonHealth
go

USE BarwonHealth
go

CREATE SCHEMA task008
go

CREATE TABLE Patient (
    UR_Number INT PRIMARY KEY,
    Name VARCHAR(50),
    Address VARCHAR(50),
    Age INT,
    Email VARCHAR(50),
    Phone VARCHAR(50)
)

CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Phone VARCHAR(50),
	Email VARCHAR(50),
    Specialty VARCHAR(50),
    Area_of_Specialization VARCHAR(50)
)

CREATE TABLE Company (
    Company_ID INT PRIMARY KEY,
    Name VARCHAR(50) ,
    Address VARCHAR(50),
    Phone VARCHAR(50)
)

CREATE TABLE Drug (
    Drug_ID INT PRIMARY KEY,
    Trade_Name VARCHAR(50),
    Strength VARCHAR(50),
    Company_ID INT,
    FOREIGN KEY (Company_ID) REFERENCES Company(Company_ID)
)

CREATE TABLE Prescription (
    Prescription_ID INT PRIMARY KEY,
    Presc_Date DATE,
    Quantity INT,
    UR_Number INT,
    Doctor_ID INT,
    FOREIGN KEY (UR_Number) REFERENCES Patient(UR_Number),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID)
)

CREATE TABLE Prescription_Drug (
    Prescription_ID INT,
    Drug_ID INT,
    PRIMARY KEY (Prescription_ID, Drug_ID),
    FOREIGN KEY (Prescription_ID) REFERENCES Prescription(Prescription_ID)
)

--1.SELECT: Retrieve all columns from the Doctor table.
SELECT * 
FROM Doctor

--2.ORDER BY: List patients in the Patient table in ascending order of their ages.
SELECT * 
FROM Patient
ORDER BY Age ASC

--3.OFFSET FETCH: Retrieve the first 10 patients from the Patient table, starting from the 5th record
SELECT * 
FROM Patient
ORDER BY UR_Number
OFFSET 4 ROWS 
FETCH NEXT 10 ROWS ONLY

--4.SELECT TOP: Retrieve the top 5 doctors from the Doctor table.
SELECT * 
FROM Doctor
ORDER BY Name
OFFSET 0 ROWS 
FETCH NEXT 5 ROWS ONLY

--5.SELECT DISTINCT: Get a list of unique address from the Patient table.
SELECT DISTINCT Address 
FROM Patient

--6.WHERE: Retrieve patients from the Patient table who are aged 25.
SELECT * 
FROM Patient
WHERE Age = 25

--7.NULL: Retrieve patients from the Patient table whose email is not provided
SELECT * 
FROM Patient
WHERE Email IS NULL

--8.AND: Retrieve doctors from the Doctor table who have experience greater than 5 years and specialize in 'Cardiology'
SELECT * 
FROM Doctor
WHERE  Specialty > 5 AND Specialty = 'Cardiology'

--9.IN: Retrieve doctors from the Doctor table whose speciality is either 'Dermatology' or 'Oncology'
SELECT * 
FROM Doctor
WHERE Specialty IN ('Dermatology', 'Oncology')

--10.BETWEEN: Retrieve patients from the Patient table whose ages are between 18 and 30.
SELECT * 
FROM Patient
WHERE Age BETWEEN 18 AND 30

--11.LIKE: Retrieve doctors from the Doctor table whose names start with 'Dr.'.
SELECT * 
FROM Doctor
WHERE Name LIKE 'Dr.%'

--12.Column & Table Aliases: Select the name and email of doctors, aliasing them as 'DoctorName' and 'DoctorEmail'.
SELECT D.Name AS DoctorName, 
       D.Email AS DoctorEmail
FROM Doctor AS D

--13.Joins: Retrieve all prescriptions with corresponding patient names.
SELECT P.Prescription_ID, Pt.Name AS PatientName
FROM Prescription P JOIN Patient Pt 
ON P.UR_Number = Pt.UR_Number

--14.GROUP BY: Retrieve the count of patients grouped by their cities.
SELECT City, COUNT(*) AS PatientCount
FROM Patient
GROUP BY City

--15.HAVING: Retrieve cities with more than 3 patients.
SELECT City, COUNT(*) AS PatientCount
FROM Patient
GROUP BY City
HAVING COUNT(*) > 3

--16.EXISTS: Retrieve patients who have at least one prescription
SELECT * 
FROM Patient Pt
WHERE EXISTS (
    SELECT 1
    FROM Prescription P
    WHERE P.UR_Number = Pt.UR_Number
)

--17.UNION: Retrieve a combined list of doctors and patients.
SELECT Name 
FROM Doctor
UNION
SELECT Name 
FROM Patient

--18.INSERT: Insert a new doctor into the Doctor table
INSERT INTO Doctor (Doctor_ID, Name, Phone, Specialty, Area_of_Specialization)
VALUES (101, 'Dr. Ahmed Ali', '0123456789', 'Cardiology', 'Heart');

--19.INSERT Multiple Rows: Insert multiple patients into the Patient table.
INSERT INTO Patient (UR_Number, Name, Address, Age, Email, Phone)
VALUES 
(1, 'Omar Hassan', 'Cairo', 23, 'omar@gmail.com', '0101234567'),
(2, 'Mona Ali', 'Alexandria', 25, NULL, '0109876543'),
(3, 'Sara Adel', 'Giza', 30, 'sara@yahoo.com', '0112233445');

--20.UPDATE: Update the phone number of a doctor.
UPDATE Doctor
SET Phone = '0100000000'
WHERE Doctor_ID = 101;

--21.UPDATE JOIN: Update the city of patients who have a prescription from a specific doctor
UPDATE Pt
SET Pt.Address = 'Mansoura'
FROM Patient Pt JOIN Prescription P 
ON Pt.UR_Number = P.UR_Number
WHERE P.Doctor_ID = 101;

--22.DELETE: Delete a patient from the Patient table
DELETE FROM Patient
WHERE UR_Number = 1;

--23.Transaction: Insert a new doctor and a patient, ensuring both operations succeed or fail together
INSERT INTO Doctor (Doctor_ID, Name, Phone, Specialty, Area_of_Specialization)
    VALUES (102, 'Dr. Sara Mohamed', '0111111111', 'Dermatology', 'Skin')

INSERT INTO Patient (UR_Number, Name, Address, Age, Email, Phone)
    VALUES (4, 'Youssef Kamal', 'Port Said', 28, 'youssef@gmail.com', '0122222222')










