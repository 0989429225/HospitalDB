from faker import Faker
import random
import pyodbc
fake = Faker("vi_VN")  # sinh dữ liệu tiếng Việt

NUM_PATIENTS = 200
NUM_EMPLOYEES = 100

with open("insert_data.sql", "w", encoding="utf-8") as f:
    # Sinh dữ liệu bệnh nhân
    for _ in range(NUM_PATIENTS):
        name = fake.name()
        gender = random.choice(["Nam", "Nữ"])
        dob = fake.date_of_birth(minimum_age=1, maximum_age=90)
        phone = "09" + str(random.randint(10000000, 99999999))
        address = fake.address().replace("\n", " ")
        f.write(f"INSERT INTO Patient (FullName, Gender, DOB, Phone, Address) "
                f"VALUES (N'{name}', N'{gender}', '{dob}', '{phone}', N'{address}');\n")

    # Sinh dữ liệu nhân viên
    for _ in range(NUM_EMPLOYEES):
        name = fake.name()
        position = random.choice(["Bác sĩ", "Y tá", "Kỹ thuật viên", "Hành chính"])
        salary = random.randint(8000000, 30000000)
        dept_id = random.randint(1, 6)  # giả sử có 6 phòng ban
        hire_date = fake.date_between(start_date='-10y', end_date='today')
        f.write(f"INSERT INTO Employee (FullName, Position, Salary, DeptID, HireDate) "
                f"VALUES (N'{name}', N'{position}', {salary}, {dept_id}, '{hire_date}');\n")
