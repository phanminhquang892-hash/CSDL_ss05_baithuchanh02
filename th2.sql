create database if not exists company_db2;
use company_db2;

-- Xóa bảng cũ nếu đã tồn tại để tránh lỗi khi chạy lại
drop table if exists Employees;

-- Tạo bảng Employees lưu thông tin nhân viên
create table Employees (
    EmpId int primary key,
    EmpName varchar(100),
    Salary int,
    DeptId int,
    Phone varchar(15)
);

-- Thêm dữ liệu mẫu vào bảng
insert into Employees (EmpId, EmpName, Salary, DeptId, Phone) 
values
(101, 'Nguyễn Thị Mai', 800, 1, '0901112233'),
(102, 'Trần Văn Hùng', 400, 2, '0912223344'),
(103, 'Lê Hoàng Phúc', 1500, 1, '0923334455'),
(104, 'Nguyễn Tuấn Anh', 2500, 3, '0934445566'),
(105, 'Phạm Trà My', 600, 2, '0945556677');

-- Lọc dữ liệu với điều kiện Salary > 800
select * 
from Employees
where Salary > 800;

-- Lọc dữ liệu trong khoảng từ 500 đến 1500
select * 
from Employees
where Salary between 500 and 1500;

-- Lọc nhân viên thuộc phòng ban 1 và 3
select * 
from Employees
where DeptId in (1, 3);

-- Tìm nhân viên có họ "Nguyễn"
select * 
from Employees
where EmpName like 'Nguyễn%';

-- Phân loại mức lương và tạo cột mới SalaryLevel
select 
    EmpId,
    EmpName,
    Salary,
    case 
        when Salary < 500 then 'Thực tập'
        when Salary < 1000 then 'Nhân viên'
        when Salary < 2000 then 'Trưởng nhóm'
        else 'Quản lý'
    end as SalaryLevel
from Employees;

drop database company_db2;