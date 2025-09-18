# 🏥 HospitalDB - Quản lý Bệnh viện

Dự án này xây dựng một cơ sở dữ liệu mẫu cho hệ thống quản lý bệnh viện.  
Bao gồm: **chi nhánh, phòng ban, nhân viên, bệnh nhân, thiết bị y tế, hồ sơ khám bệnh**.  

---

## 📂 Cấu trúc dự án
HospitalDB/
│── schema.sql # File tạo database và các bảng
│── queries.sql # File chứa các câu truy vấn, procedure và trigger
│── hospital_data_generator.py # Script Python sinh dữ liệu mẫu và xuất ra file .sql
│── generated_data.sql # File dữ liệu mẫu được sinh ra (INSERT INTO ...)
│── README.md # Tài liệu hướng dẫn

---

## ⚙️ Yêu cầu
- **SQL Server 2019+** (hoặc SSMS để thao tác database)  
- **Python 3.10+**  
- Thư viện Python:
  ```bash
  pip install pyodbc faker
🚀 Cách sử dụng
1. Tạo database và bảng

Mở SQL Server Management Studio (SSMS) và chạy file:
schema.sql

2.Sinh dữ liệu mẫu bằng Python

Trong thư mục project, chạy:
python hospital_data_generator.py
👉 Lệnh này sẽ tạo ra file generated_data.sql chứa dữ liệu mẫu.

3.Chèn dữ liệu vào database

Mở SSMS và chạy:
generated_data.sql

4. Chạy các truy vấn nâng cao

Mở file:
queries.sql

Trong đó bao gồm:

~20 câu truy vấn SELECT nâng cao

2 Stored Procedure

2 Trigger

📊 Ví dụ một số truy vấn có trong queries.sql

Liệt kê 5 nhân viên có lương cao nhất theo từng phòng ban

Tìm bệnh nhân có nhiều lần khám bệnh nhất trong 6 tháng gần đây

Đếm số lượng thiết bị y tế đang ở trạng thái Bảo trì theo từng khoa

Thống kê số lượng hồ sơ bệnh án theo từng bác sĩ

📝 Ghi chú

Bạn có thể mở rộng thêm bảng như: Hóa đơn, Ca phẫu thuật, Thuốc men, ...

Có thể chỉnh sửa script Python để sinh dữ liệu lớn hơn (10k - 100k bản ghi).

Nếu muốn chạy toàn bộ pipeline tự động (Python tạo DB + Insert dữ liệu trực tiếp vào SQL Server), bạn có thể mở rộng hospital_data_generator.py để gọi schema.sql và queries.sql.

.

👨‍💻 Tác giả

Huỳnh Quốc An (SQL Project - 2025)
#vietnamese #SQL Server
