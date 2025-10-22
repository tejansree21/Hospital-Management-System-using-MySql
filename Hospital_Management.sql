-- 1. Create the database

CREATE DATABASE HospitalManagement;
USE HospitalManagement;

-- 2. Create Tables
-- Doctor Tables

CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY AUTO_INCREMENT,
    Doctor_Name VARCHAR(100),
    Specialization VARCHAR(100),
    Phone VARCHAR(15),
    Email VARCHAR(100),
    Department_ID INT
);

-- Department Table
CREATE TABLE Department (
    Department_ID INT PRIMARY KEY AUTO_INCREMENT,
    Department_Name VARCHAR(100),
    Location VARCHAR(100)
);

-- Patient Table
CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_Name VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    Address VARCHAR(200),
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

-- Appointment Table
CREATE TABLE Appointment (
    Appointment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT,
    Doctor_ID INT,
    Appointment_Date DATE,
    Diagnosis VARCHAR(200),
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID),
    FOREIGN KEY (Doctor_ID) REFERENCES Doctor(Doctor_ID)
);

-- Treatment Table
CREATE TABLE Treatment (
    Treatment_ID INT PRIMARY KEY AUTO_INCREMENT,
    Appointment_ID INT,
    Treatment_Description VARCHAR(200),
    Medicine_Prescribed VARCHAR(200),
    Treatment_Cost DECIMAL(10,2),
    FOREIGN KEY (Appointment_ID) REFERENCES Appointment(Appointment_ID)
);

-- Biling Table
CREATE TABLE Billing (
    Bill_ID INT PRIMARY KEY AUTO_INCREMENT,
    Patient_ID INT,
    Total_Amount DECIMAL(10,2),
    Payment_Status VARCHAR(50),
    Bill_Date DATE,
    FOREIGN KEY (Patient_ID) REFERENCES Patient(Patient_ID)
);

-- 3. Insert Sample Data
-- Department Data
INSERT INTO Department (Department_Name, Location)
VALUES
('Cardiology', 'Block A'),
('Neurology', 'Block B'),
('Orthopedics', 'Block C'),
('Pediatrics', 'Block D');

-- Doctor Data
INSERT INTO Doctor (Doctor_Name, Specialization, Phone, Email, Department_ID)
VALUES
('Dr. Meera Rao', 'Cardiologist', '9876543210', 'meera@hospital.com', 1),
('Dr. Rajesh Kumar', 'Neurologist', '9876501234', 'rajesh@hospital.com', 2),
('Dr. Anjali Singh', 'Orthopedic', '9876512345', 'anjali@hospital.com', 3),
('Dr. Suresh Patel', 'Pediatrician', '9876523456', 'suresh@hospital.com', 4);

-- Patient Data
INSERT INTO Patient (Patient_Name, Gender, Age, Address, Phone, Email)
VALUES
('Amit Sharma', 'Male', 35, 'Delhi', '9998887776', 'amit@gmail.com'),
('Priya Das', 'Female', 29, 'Mumbai', '8887776665', 'priya@gmail.com'),
('Ravi Kumar', 'Male', 45, 'Chennai', '7776665554', 'ravi@gmail.com'),
('Neha Verma', 'Female', 6, 'Kolkata', '6665554443', 'neha@gmail.com');

-- Appointment Data
INSERT INTO Appointment (Patient_ID, Doctor_ID, Appointment_Date, Diagnosis)
VALUES
(1, 1, '2025-10-05', 'Chest Pain'),
(2, 2, '2025-10-06', 'Headache'),
(3, 3, '2025-10-07', 'Knee Injury'),
(4, 4, '2025-10-08', 'Fever');

-- Treatment Data
INSERT INTO Treatment (Appointment_ID, Treatment_Description, Medicine_Prescribed, Treatment_Cost)
VALUES
(1, 'ECG and Blood Pressure Check', 'Aspirin', 1500.00),
(2, 'Brain MRI and Consultation', 'Paracetamol', 3000.00),
(3, 'X-ray and Physiotherapy', 'Painkiller', 2500.00),
(4, 'Flu Diagnosis and Medication', 'Antibiotic Syrup', 800.00);

-- Biling Data
INSERT INTO Billing (Patient_ID, Total_Amount, Payment_Status, Bill_Date)
VALUES
(1, 1500.00, 'Paid', '2025-10-05'),
(2, 3000.00, 'Pending', '2025-10-06'),
(3, 2500.00, 'Paid', '2025-10-07'),
(4, 800.00, 'Paid', '2025-10-08');


-- Some Queries to Practice
-- View all patients with assigned doctor
SELECT P.Patient_Name, D.Doctor_Name, D.Specialization, A.Appointment_Date
FROM Patient P
JOIN Appointment A ON P.Patient_ID = A.Patient_ID
JOIN Doctor D ON A.Doctor_ID = D.Doctor_ID;

-- Show treatments and total costs
SELECT P.Patient_Name, T.Treatment_Description, T.Medicine_Prescribed, T.Treatment_Cost
FROM Patient P
JOIN Appointment A ON P.Patient_ID = A.Patient_ID
JOIN Treatment T ON A.Appointment_ID = T.Appointment_ID;

-- Show pending bills
SELECT P.Patient_Name, B.Total_Amount, B.Payment_Status
FROM Billing B
JOIN Patient P ON B.Patient_ID = P.Patient_ID
WHERE B.Payment_Status = 'Pending';

-- Total revenue generated
SELECT SUM(Total_Amount) AS Total_Revenue FROM Billing WHERE Payment_Status = 'Paid';

-- 5. Create a View
CREATE VIEW DoctorAppointments AS
SELECT D.Doctor_Name, COUNT(A.Appointment_ID) AS Total_Appointments
FROM Doctor D
JOIN Appointment A ON D.Doctor_ID = A.Doctor_ID
GROUP BY D.Doctor_Name;

-- 6. Create a stored procedure
DELIMITER //
CREATE PROCEDURE GetPatientHistory(IN patient_id INT)
BEGIN
    SELECT P.Patient_Name, A.Appointment_Date, A.Diagnosis, T.Medicine_Prescribed
    FROM Patient P
    JOIN Appointment A ON P.Patient_ID = A.Patient_ID
    JOIN Treatment T ON A.Appointment_ID = T.Appointment_ID
    WHERE P.Patient_ID = patient_id;
END //
DELIMITER ;

-- Example
CALL GetPatientHistory(1);

-- 7. Create a Trigger
DELIMITER //
CREATE TRIGGER UpdateBillingAfterTreatment
AFTER INSERT ON Treatment
FOR EACH ROW
BEGIN
    UPDATE Billing
    SET Total_Amount = Total_Amount + NEW.Treatment_Cost
    WHERE Patient_ID = (SELECT Patient_ID FROM Appointment WHERE Appointment_ID = NEW.Appointment_ID);
END //
DELIMITER ;





