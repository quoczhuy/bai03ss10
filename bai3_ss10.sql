-- 1. TẠO BẢNG DỮ LIỆU GỐC
CREATE TABLE IT_Users (
    User_ID INT PRIMARY KEY,
    Username VARCHAR(50),
    Department VARCHAR(50),
    Role VARCHAR(50),
    Access_Level INT
);

-- 2. CHÈN DỮ LIỆU MẪU
INSERT INTO IT_Users (User_ID, Username, Department, Role, Access_Level)
VALUES 
(1, 'huy_it', 'IT', 'Admin', 5),
(2, 'nguyen_hr', 'HR', 'Manager', 3),
(3, 'an_it', 'IT', 'Developer', 4),
(4, 'binh_hr', 'HR', 'Staff', 2);

-- 3. TẠO VIEW DÀNH RIÊNG CHO PHÒNG IT
-- View này chỉ lọc ra các nhân viên thuộc Department là 'IT'
CREATE OR REPLACE VIEW IT_Department_View AS
SELECT User_ID, Username, Role, Access_Level
FROM IT_Users
WHERE Department = 'IT';

-- 4. THIẾT LẬP QUYỀN TRUY CẬP (ACCESS CONTROL)
-- Giả sử chúng ta có một User trong Database tên là 'it_manager'
-- Chúng ta sẽ cấp quyền xem và chỉnh sửa TRÊN VIEW, thay vì trên bảng gốc

-- Cấp quyền xem dữ liệu
GRANT SELECT ON IT_Department_View TO 'it_manager'@'localhost';

-- Cấp quyền cập nhật dữ liệu (ví dụ: đổi Role hoặc Access_Level)
GRANT UPDATE ON IT_Department_View TO 'it_manager'@'localhost';

-- 5. KIỂM TRA KẾT QUẢ
-- Xem dữ liệu qua View (Sẽ chỉ thấy huy_it và an_it)
SELECT * FROM IT_Department_View;