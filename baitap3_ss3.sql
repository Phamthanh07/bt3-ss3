create database customer;

use customer;

-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20), -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Dữ liệu mẫu với các "bẫy dữ liệu"
-- Lưu ý: Trong MySQL không cần tiền tố N' trước các chuỗi tiếng Việt
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (loyal)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'), -- Lỗi: Không có email
('Phạm Minh D', 'pmd@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), -- Lỗi: Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active'); -- Lỗi: Sai địa chỉ

/* TRUY VẤN DANH SÁCH KHÁCH HÀNG HÀ NỘI 
   Mục tiêu: Lấy thông tin gửi Email kích cầu cho khách hàng cũ
*/

SELECT 
    FullName, 
    Email
FROM 
    CUSTOMERS
WHERE 
    City = 'Hà Nội'                          -- 1. Chỉ lấy khách hàng tại Hà Nội
    AND LastPurchaseDate < '2026-04-01'      -- 2. Không mua hàng từ hơn 6 tháng trước
    AND Email IS NOT NULL                    -- 3. Bắt buộc phải có Email (Tránh bẫy NULL)
    AND Status <> 'Locked';                  -- 4. Tài khoản phải đang hoạt động