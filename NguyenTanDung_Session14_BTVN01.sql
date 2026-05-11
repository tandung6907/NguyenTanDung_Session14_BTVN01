CREATE DATABASE homework_ss14;
USE homework_ss14;

-- PHẦN 1: KHỞI TẠO CẤU TRÚC BẢNG 

-- 1. Bảng Bệnh nhân (Patients)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

-- 2. Bảng Nhân sự / Bác sĩ (Employees)
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

-- 3. Bảng Khoa (Departments)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

-- 4. Bảng Giường bệnh (Beds)
CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    patient_id INT DEFAULT NULL, -- NULL nghĩa là giường trống
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 5. Bảng Lịch khám (Appointments)
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

-- 6. Bảng Kho Vật tư Y tế (Inventory)
CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- 7. Bảng Kho Thuốc (Medicines)
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 8. Bảng Công nợ Bệnh nhân (Patient_Invoices)
CREATE TABLE Patient_Invoices (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2) NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 9. Bảng Sản phẩm (Products)
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 10. Bảng Dịch vụ khám (Services) 
CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

-- 11. Bảng Ví điện tử (Wallets) 
CREATE TABLE Wallets (
    patient_id INT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Active', -- 'Active', 'Inactive'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 12. Bảng Lịch sử sử dụng dịch vụ (Service_Usages) 
CREATE TABLE Service_Usages (
    usage_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    service_id INT NOT NULL,
    actual_price DECIMAL(18,2) DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- PHẦN 2: CHÈN DỮ LIỆU MẪU (TEST CASES)
-- Chèn Bệnh nhân
INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

-- Chèn Nhân sự 
INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);

-- Chèn Khoa
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Khoa Ngoai'),
(2, 'Khoa Noi'),
(3, 'Khoa ICU');

-- Chèn Giường bệnh
INSERT INTO Beds (bed_id, dept_id, patient_id) VALUES
(101, 1, 1),    -- Bệnh nhân 1 đang nằm giường 101 Khoa Ngoại
(201, 2, NULL), -- Giường 201 Khoa Nội đang trống
(301, 3, 2);    -- Bệnh nhân 2 đang nằm ICU

-- Chèn Lịch khám 
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

-- Chèn Vật tư 
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

-- Chèn Thuốc
INSERT INTO Medicines (medicine_id, name, price, stock) VALUES
(1, 'Amoxicillin 500mg', 15000, 100),  -- Tồn kho nhiều
(2, 'Panadol Extra', 5000, 5);         -- Tồn kho ít

-- Chèn Công nợ Bệnh nhân
INSERT INTO Patient_Invoices (patient_id, total_due) VALUES
(1, 1500000.00), -- Đã sửa: Nợ 1.5tr để test bài Giải phóng giường bệnh
(2, 0),
(3, 0);

-- Chèn Sản phẩm E-commerce 
INSERT INTO Products (name, price, stock) VALUES
('May do huyet ap Omron', 850000.00, 20),
('May do duong huyet', 450000.00, 15);

-- Chèn Dịch vụ
INSERT INTO Services (service_id, name, price) VALUES
(1, 'Sieu am o bung', 200000.00),
(2, 'Xet nghiem mau', 150000.00),
(3, 'Chup X-Quang', 250000.00);

-- Chèn Ví điện tử
INSERT INTO Wallets (patient_id, balance, status) VALUES
(1, 500000.00, 'Active'),    -- Test Case 1: Đủ tiền thanh toán
(2, 50000.00, 'Active'),     -- Test Case 3: Cháy ví (Chỉ có 50k, không đủ khám 200k)
(3, 1000000.00, 'Inactive'); -- Test Case 2: Nhiều tiền nhưng thẻ bị khóa

-- PHẦN A: PHÂN TÍCH LỖI
-- bước 1: gọi thủ tục lỗi cũ (giả lập) để tái hiện sự cố
-- call payhospitalfee(1, 200000);

-- bước 2: kiểm tra trạng thái ví và công nợ sau khi lỗi xảy ra
select
    w.patient_id,
    w.balance        as so_du_vi,
    w.status         as trang_thai_vi,
    pi.total_due     as cong_no_hien_tai
from wallets w
join patient_invoices pi on w.patient_id = pi.patient_id
where w.patient_id = 1;

-- nhận xét vi phạm acid:
-- sự cố "tiền đã trừ nhưng nợ không giảm" vi phạm tính ATOMICITY (nguyên tử).
-- nguyên lý atomicity yêu cầu toàn bộ các thao tác trong một giao dịch phải
-- cùng thành công hoặc cùng thất bại (all-or-nothing). khi máy chủ gặp sự cố
-- sau khi update wallets nhưng trước khi update patient_invoices, chỉ một nửa
-- giao dịch được ghi xuống đĩa, dẫn đến dữ liệu không nhất quán.


-- PHẦN B: SỬA CHỮA MÃ NGUỒN
-- bước 1: xóa thủ tục cũ
drop procedure if exists payhospitalfee;

delimiter //

-- bước 2: viết lại thủ tục mới có transaction, commit và rollback
create procedure payhospitalfee(
    in p_patient_id  int,
    in p_amount      decimal(18,2)
)
begin
    -- khai báo biến xử lý lỗi
    declare v_balance     decimal(18,2) default 0;
    declare v_status      varchar(20)   default '';
    declare v_total_due   decimal(18,2) default 0;
    declare exit handler for sqlexception
    begin
        -- nếu có bất kỳ lỗi sql nào xảy ra, rollback toàn bộ giao dịch
        rollback;
        signal sqlstate '45000'
            set message_text = 'lỗi: giao dịch thất bại, đã rollback toàn bộ thao tác!';
    end;

    -- bắt đầu giao dịch
    start transaction;

    -- kiểm tra ví có tồn tại và đang active không
    select balance, status
    into   v_balance, v_status
    from   wallets
    where  patient_id = p_patient_id
    for update;  -- khóa dòng để tránh race condition

    if v_status != 'active' then
        rollback;
        signal sqlstate '45000'
            set message_text = 'lỗi: ví điện tử không hoạt động hoặc bị khóa!';
    end if;

    -- kiểm tra số dư có đủ không
    if v_balance < p_amount then
        rollback;
        signal sqlstate '45000'
            set message_text = 'lỗi: số dư ví không đủ để thanh toán!';
    end if;

    -- kiểm tra công nợ bệnh nhân có đủ để trừ không
    select total_due
    into   v_total_due
    from   patient_invoices
    where  patient_id = p_patient_id
    for update;  -- khóa dòng

    if v_total_due < p_amount then
        rollback;
        signal sqlstate '45000'
            set message_text = 'lỗi: số tiền thanh toán vượt quá công nợ hiện tại!';
    end if;

    -- thao tác 1: trừ tiền trong ví
    update wallets
    set    balance = balance - p_amount
    where  patient_id = p_patient_id;

    -- thao tác 2: giảm trừ công nợ
    update patient_invoices
    set    total_due     = total_due - p_amount,
           last_updated  = current_timestamp
    where  patient_id = p_patient_id;

    -- nếu cả hai thao tác thành công, xác nhận giao dịch
    commit;

end //

delimiter ;

-- PHẦN C: KIỂM THỬ VỚI DỮ LIỆU MẪU
-- test 1: bệnh nhân 1 - đủ tiền thanh toán
-- ví: 500,000 | công nợ: 1,500,000 | thanh toán: 200,000
-- kết quả mong đợi: thành công -> ví còn 300,000 | nợ còn 1,300,000
call payhospitalfee(1, 200000);

select 'test case 1 - thanh toan thanh cong' as ket_qua;
select patient_id, balance as so_du_vi_sau from wallets where patient_id = 1;
select patient_id, total_due as cong_no_sau from patient_invoices where patient_id = 1;


-- test 2: bệnh nhân 3 - ví bị khóa (inactive) 
-- ví: 1,000,000 nhưng status = 'inactive'
-- kết quả mong đợi: thất bại -> rollback, không thay đổi dữ liệu
call payhospitalfee(3, 100000);

select 'test case 2 - vi bi khoa' as ket_qua;
select patient_id, balance as so_du_vi_sau, status from wallets where patient_id = 3;


-- test 3: bệnh nhân 2 - số dư không đủ (cháy ví) 
-- ví: 50,000 | muốn thanh toán: 200,000
-- kết quả mong đợi: thất bại -> rollback, số dư không đổi
call payhospitalfee(2, 200000);

select 'test case 3 - so du khong du' as ket_qua;
select patient_id, balance as so_du_vi_sau from wallets where patient_id = 2;