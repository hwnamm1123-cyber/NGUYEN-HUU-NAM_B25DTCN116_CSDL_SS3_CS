CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY IDENTITY(1,1),
	FullName VARCHAR(100),
	Email VARCHAR(100),
	City VARCHAR(50),
	LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
	Status VARCHAR(20), -- Trạng thái tài khoản (Active, Locked ... )
	Gender VARCHAR(10),
	Date0fBirth DATE,
	Points INT,
	Address VARCHAR(255)
);

-- 2. Dữ liệu mâu với các "Bây dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyen Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active' ),
-- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active' ),
-- Mới mua (loại )
(N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active' ),
-- Loi: Không co Email
(N'Pham Minh D', 'dpm@gmail.com', N'Ha Noi', '2024-12-01', 'Locked' ), 
-- Lôi: Tài khoản bị khóa
(N'Hoang An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active' );
-- Lôi: Sai thành phố

-- gq: 1 lấy vtri hnoi, 2 tgian mua hàng, 3 email hợp lệ, 4 trạng thái tk k bị khóa

select 
	FullName, 
    Email
from 
	CUSTOMERS 
where
	-- 1 lọc kv
    City = N'Hà Nội'
    
    -- lọc kh đã mua <6 tháng
    and LastPurchaseDate <= '2025-10-16'
    
    -- 3 loại email bị trống
    and Email is not null
    
    -- 4 loại tk đang khóa
    and Status = 'Active';