-- Xóa DB cũ (nếu có) và tạo mới
USE master;
GO
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'HospitalDB')
BEGIN
    ALTER DATABASE HospitalDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE HospitalDB;
END
GO

CREATE DATABASE HospitalDB;
GO
USE HospitalDB;
GO

-- ========== BẢNG CHI NHÁNH ==========
CREATE TABLE Branch (
    BranchID INT IDENTITY PRIMARY KEY,
    BranchName NVARCHAR(100) NOT NULL,
    Address NVARCHAR(200),
    Phone VARCHAR(20)
);

-- ========== BẢNG PHÒNG BAN ==========
CREATE TABLE Department (
    DeptID INT IDENTITY PRIMARY KEY,
    DeptName NVARCHAR(100) NOT NULL,
    BranchID INT FOREIGN KEY REFERENCES Branch(BranchID)
);

-- ========== BẢNG NHÂN VIÊN ==========
CREATE TABLE Employee (
    EmpID INT IDENTITY PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Position NVARCHAR(50),
    Salary DECIMAL(15,2),
    DeptID INT FOREIGN KEY REFERENCES Department(DeptID),
    HireDate DATE
);

-- ========== BẢNG BỆNH NHÂN ==========
CREATE TABLE Patient (
    PatientID INT IDENTITY PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Gender NVARCHAR(10),
    DOB DATE,
    Phone VARCHAR(20),
    Address NVARCHAR(200)
);

-- ========== BẢNG THIẾT BỊ Y TẾ ==========
CREATE TABLE MedicalDevice (
    DeviceID INT IDENTITY PRIMARY KEY,
    DeviceName NVARCHAR(100) NOT NULL,
    DeptID INT FOREIGN KEY REFERENCES Department(DeptID),
    PurchaseDate DATE,
    Status NVARCHAR(50)
);

-- ========== BẢNG HỒ SƠ KHÁM BỆNH ==========
CREATE TABLE MedicalRecord (
    RecordID INT IDENTITY PRIMARY KEY,
    PatientID INT FOREIGN KEY REFERENCES Patient(PatientID),
    EmpID INT FOREIGN KEY REFERENCES Employee(EmpID),
    Diagnosis NVARCHAR(200),
    Treatment NVARCHAR(200),
    RecordDate DATE
);

-- ========== INSERT DỮ LIỆU MẪU (ít để test nhanh) ==========
INSERT INTO Branch (BranchName, Address, Phone) VALUES
(N'Bệnh viện Trung tâm HCM', N'Quận 1, TP.HCM', '0281111111'),
(N'Bệnh viện Gò Vấp', N'Quận Gò Vấp, TP.HCM', '0282222222'),
(N'Bệnh viện Hóc Môn', N'Hóc Môn, TP.HCM', '0283333333');

INSERT INTO Department (DeptName, BranchID) VALUES
(N'Nội tổng quát', 1),
(N'Ngoại tổng quát', 1),
(N'Khoa Nhi', 2),
(N'Khoa Tim mạch', 2),
(N'Khoa Cấp cứu', 3),
(N'Khoa Chẩn đoán hình ảnh', 3);
