# Hospital Management System (SQL Project)

### Overview
This project implements a **Hospital Management System** using SQL.  
It helps manage **patients, doctors, departments, appointments, treatments, and billing** efficiently.  
The database ensures secure, structured storage and easy access to critical hospital data.

---

### Database Schema
- **Department** → Stores department details  
- **Doctor** → Doctor information with specialization  
- **Patient** → Patient demographics and contact info  
- **Appointment** → Links patients and doctors  
- **Treatment** → Stores treatment details and medicines  
- **Billing** → Handles patient billing and payments  

---

### Technologies Used
- **MySQL 8.0+**
- **SQL Workbench / phpMyAdmin**
- **ERD Tool** (optional, for visualization)

---

### Features
 - Add and manage patient, doctor, and department data  
 - Schedule and track appointments  
 - Record treatments and prescribed medicines  
 - Generate and update patient bills  
 - Create reports (e.g., total revenue, pending bills)  
 - Use **views**, **stored procedures**, and **triggers** for automation  

---

### Sample Queries
```sql
-- All Patients with Doctor Details
SELECT P.Patient_Name, D.Doctor_Name, A.Appointment_Date
FROM Patient P
JOIN Appointment A ON P.Patient_ID = A.Patient_ID
JOIN Doctor D ON A.Doctor_ID = D.Doctor_ID;

-- Pending Bills
SELECT P.Patient_Name, B.Total_Amount
FROM Billing B
JOIN Patient P ON B.Patient_ID = P.Patient_ID
WHERE B.Payment_Status = 'Pending';
