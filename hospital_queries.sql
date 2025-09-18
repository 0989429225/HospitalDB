--Liệt kê tất cả nhân viên theo từng phòng ban
SELECT e.EmpID, e.FullName, e.Position, d.DeptName
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID
ORDER BY d.DeptName, e.FullName;


--Đếm số nhân viên ở mỗi chi nhánh
SELECT b.BranchName, COUNT(e.EmpID) AS TotalEmployees
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID
JOIN Branch b ON d.BranchID = b.BranchID
GROUP BY b.BranchName;


--Top 1 nhân viên có lương cao nhất
SELECT TOP 1 FullName, Salary
FROM Employee
ORDER BY Salary DESC;


--Lương trung bình của mỗi phòng ban
SELECT d.DeptName, AVG(e.Salary) AS AvgSalary
FROM Employee e
JOIN Department d ON e.DeptID = d.DeptID
GROUP BY d.DeptName;



--Danh sách bệnh nhân và tuổi
SELECT FullName, DATEDIFF(YEAR, DOB, GETDATE()) AS Age
FROM Patient
ORDER BY Age DESC;


--Số lượng hồ sơ khám bệnh của mỗi bệnh nhân
SELECT p.FullName, COUNT(m.RecordID) AS RecordCount
FROM Patient p
LEFT JOIN MedicalRecord m ON p.PatientID = m.PatientID
GROUP BY p.FullName
ORDER BY RecordCount DESC;



--Danh sách thiết bị và khoa quản lý
SELECT md.DeviceName, d.DeptName, md.Status
FROM MedicalDevice md
JOIN Department d ON md.DeptID = d.DeptID;



--Thiết bị đang hỏng
SELECT DeviceName, Status
FROM MedicalDevice
WHERE Status = N'Hỏng';



--Hồ sơ khám bệnh theo ngày gần nhất
SELECT TOP 10 m.RecordID, p.FullName AS Patient, e.FullName AS Doctor, m.Diagnosis, m.RecordDate
FROM MedicalRecord m
JOIN Patient p ON m.PatientID = p.PatientID
JOIN Employee e ON m.EmpID = e.EmpID
ORDER BY m.RecordDate DESC;



--Tổng số bệnh nhân mỗi chi nhánh
SELECT b.BranchName, COUNT(DISTINCT p.PatientID) AS TotalPatients
FROM MedicalRecord m
JOIN Patient p ON m.PatientID = p.PatientID
JOIN Employee e ON m.EmpID = e.EmpID
JOIN Department d ON e.DeptID = d.DeptID
JOIN Branch b ON d.BranchID = b.BranchID
GROUP BY b.BranchName;



--Nhân viên được thuê trong năm 2024
SELECT FullName, HireDate
FROM Employee
WHERE YEAR(HireDate) = 2024;



--Số bệnh nhân nam/nữ
SELECT Gender, COUNT(*) AS CountPatient
FROM Patient
GROUP BY Gender;



--Hồ sơ bệnh án có chẩn đoán liên quan đến tim
SELECT RecordID, Diagnosis, Treatment
FROM MedicalRecord
WHERE Diagnosis LIKE N'%tim%';


--Top 3 phòng ban có nhiều nhân viên nhất
SELECT TOP 3 d.DeptName, COUNT(e.EmpID) AS TotalEmployees
FROM Department d
JOIN Employee e ON d.DeptID = e.DeptID
GROUP BY d.DeptName
ORDER BY TotalEmployees DESC;



--Bệnh nhân chưa từng có hồ sơ khám bệnh
SELECT p.FullName
FROM Patient p
LEFT JOIN MedicalRecord m ON p.PatientID = m.PatientID
WHERE m.RecordID IS NULL;



--Thiết bị mua trong năm 2023
SELECT DeviceName, PurchaseDate
FROM MedicalDevice
WHERE YEAR(PurchaseDate) = 2023;


--Tuổi trung bình bệnh nhân mỗi khoa
SELECT d.DeptName, AVG(DATEDIFF(YEAR, p.DOB, GETDATE())) AS AvgAge
FROM MedicalRecord m
JOIN Patient p ON m.PatientID = p.PatientID
JOIN Employee e ON m.EmpID = e.EmpID
JOIN Department d ON e.DeptID = d.DeptID
GROUP BY d.DeptName;



--Nhân viên làm việc trên 5 năm
SELECT FullName, HireDate
FROM Employee
WHERE DATEDIFF(YEAR, HireDate, GETDATE()) > 5;



--Hồ sơ khám bệnh của một bệnh nhân cụ thể
SELECT m.RecordID, m.Diagnosis, m.Treatment, m.RecordDate, e.FullName AS Doctor
FROM MedicalRecord m
JOIN Employee e ON m.EmpID = e.EmpID
WHERE m.PatientID = 1;



--Liệt kê chi nhánh và số phòng ban
SELECT b.BranchName, COUNT(d.DeptID) AS TotalDepartments
FROM Branch b
LEFT JOIN Department d ON b.BranchID = d.BranchID
GROUP BY b.BranchName;



---Store Proceduré
--Thêm bệnh nhân mới
CREATE PROCEDURE AddNewPatient
    @FullName NVARCHAR(100),
    @Gender NVARCHAR(10),
    @DOB DATE,
    @Phone VARCHAR(20),
    @Address NVARCHAR(200)
AS
BEGIN
    INSERT INTO Patient (FullName, Gender, DOB, Phone, Address)
    VALUES (@FullName, @Gender, @DOB, @Phone, @Address);

    PRINT N'Đã thêm bệnh nhân mới thành công!';
END;
--hàm gọi
EXEC AddNewPatient 
    @FullName = N'Nguyễn Văn A',
    @Gender = N'Nam',
    @DOB = '1990-05-20',
    @Phone = '0909123456',
    @Address = N'Quận 12, TP.HCM';



--Lấy danh sách hồ sơ bệnh án của một bệnh nhân
CREATE PROCEDURE GetPatientRecords
    @PatientID INT
AS
BEGIN
    SELECT m.RecordID, m.RecordDate, m.Diagnosis, m.Treatment,
           e.FullName AS Doctor
    FROM MedicalRecord m
    JOIN Employee e ON m.EmpID = e.EmpID
    WHERE m.PatientID = @PatientID
    ORDER BY m.RecordDate DESC;
END;
--hàm gọi
EXEC GetPatientRecords @PatientID = 1;



---Trigger
--Tự động cập nhật trạng thái thiết bị khi thêm mới
CREATE TRIGGER trg_SetDefaultDeviceStatus
ON MedicalDevice
AFTER INSERT
AS
BEGIN
    UPDATE MedicalDevice
    SET Status = N'Đang hoạt động'
    WHERE DeviceID IN (SELECT DeviceID FROM inserted)
      AND Status IS NULL;
END;


--Ghi log khi thêm hồ sơ khám bệnh
-- Bảng log
CREATE TABLE MedicalRecordLog (
    LogID INT IDENTITY PRIMARY KEY,
    RecordID INT,
    PatientID INT,
    EmpID INT,
    ActionTime DATETIME DEFAULT GETDATE(),
    Action NVARCHAR(50)
);

-- Trigger
CREATE TRIGGER trg_LogMedicalRecordInsert
ON MedicalRecord
AFTER INSERT
AS
BEGIN
    INSERT INTO MedicalRecordLog (RecordID, PatientID, EmpID, Action)
    SELECT RecordID, PatientID, EmpID, N'Thêm hồ sơ mới'
    FROM inserted;
END;


