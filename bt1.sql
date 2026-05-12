CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100) NOT NULL,
    Age INT,
    Room_Number VARCHAR(20),
    HIV_Status VARCHAR(20),
    Mental_Health_History TEXT
);

INSERT INTO Patients 
(Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Nguyen Van A', 30, 'A101', 'Negative', 'None'),
(2, 'Tran Thi B', 45, 'B202', 'Positive', 'Anxiety'),
(3, 'Le Van C', 60, 'C303', 'Negative', 'Depression');

CREATE VIEW Reception_Patient_View AS
SELECT 
    Patient_ID,
    Full_Name,
    Age,
    Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;

-- Kiểm tra dữ liệu qua View
SELECT * FROM Reception_Patient_View;

-- Cập nhật tuổi hợp lệ
UPDATE Reception_Patient_View
SET Age = 35
WHERE Patient_ID = 1;

-- Kiểm tra lại dữ liệu
SELECT * FROM Reception_Patient_View;

-- Thử cập nhật tuổi không hợp lệ
UPDATE Reception_Patient_View
SET Age = -5
WHERE Patient_ID = 2;