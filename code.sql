-- tạo database
CREATE DATABASE QLKS

-- tạo bảng Room
CREATE TABLE Room
(
      RoomID CHAR(4)  PRIMARY KEY,
  RoomNumber VARCHAR(7) NOT NULL UNIQUE,
    RoomType VARCHAR(20) NOT NULL CHECK (RoomType IN ('Single', 'Double', 'Deluxe')),
       Price DECIMAL(19, 4) NOT NULL,
      Status VARCHAR(50) NOT NULL CHECK (Status IN ('Available', 'Booked', 'Cleaning')),
  EmployeeID CHAR(4),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);


-- tạo bảng Customer
CREATE TABLE Customer
(
  CustomerID CHAR(4)  PRIMARY KEY,
     CusName VARCHAR(50) NOT NULL,
     CID_PPT INT NOT NULL UNIQUE,
    CusPhone VARCHAR(15) NOT NULL UNIQUE,
    CusEmail VARCHAR(50) NOT NULL UNIQUE CHECK (CusEmail LIKE '%_@__%.__%'),
   DateBirth DATETIME2 NOT NULL,
  CusAddress VARCHAR(255) NOT NULL
);

-- tạo bảng Services
CREATE TABLE Services
(
    ServiceID CHAR(4) PRIMARY KEY,
  ServiceName VARCHAR(50) NOT NULL,
 ServicePrice DECIMAL(19,2) NOT NULL
);

-- tạo bảng Employee
CREATE TABLE Employee
(
  EmployeeID CHAR(4) PRIMARY KEY,
     EmpName NVARCHAR(50) NOT NULL,
 EmpPosition NVARCHAR(50) NOT NULL CHECK (EmpPosition IN ('Management', 'Service and Support', 'Technical and Security')),
    EmpEmail VARCHAR(50) NOT NULL UNIQUE CHECK (EmpEmail LIKE '%_@__%.__%'),
    EmpPhone VARCHAR(50) NOT NULL UNIQUE,
   StartDate DATETIME2 NOT NULL
);

-- tạo bảng Bill
CREATE TABLE Bill
(
        BillID CHAR(4) PRIMARY KEY,
    CustomerID CHAR(4),
    EmployeeID CHAR(4),
        Amount DECIMAL(30, 2) NOT NULL,
 PaymentMethod VARCHAR(50) CHECK (PaymentMethod IN('Cash', 'Card', 'QR')),
   PaymentDate DATETIME2,
 PaymentStatus VARCHAR(50) NOT NULL CHECK (PaymentStatus IN ('Owing', 'Completed', 'Cancelled')),
   FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
   FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

-- tạo bảng Booking
CREATE TABLE Booking
(
    BookingID CHAR(4) PRIMARY KEY,
       RoomID CHAR(4),
   CustomerID CHAR(4),
  CheckInDate DATETIME2 NOT NULL,
 CheckOutDate DATETIME2 NOT NULL,
    FOREIGN KEY (RoomID) REFERENCES Room(RoomID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- tạo bảng ServiceUsage
CREATE TABLE ServiceUsage
(
    ServiceUsageID CHAR(4) PRIMARY KEY,
         ServiceID CHAR(4),
        CustomerID CHAR(4),
          Quantity INT NOT NULL,
         UsageDate DATETIME2 NOT NULL,
    FOREIGN KEY (ServiceID) REFERENCES Services(ServiceID),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- nhập dữ liệu cho Room
INSERT INTO Room (RoomID, RoomNumber, RoomType, Price, Status, EmployeeID) VALUES
('R001', '101', 'Single', 700000.00, 'Available', 'E001'),
('R002', '102', 'Double', 1299999.00, 'Booked', 'E002'),
('R003', '103', 'Deluxe', 3000000.00, 'Cleaning', 'E003'),
('R004', '104', 'Single', 700000.00, 'Available', 'E001'),
('R005', '105', 'Double', 1299999.00, 'Available', 'E002'),
('R006', '106', 'Deluxe', 3000000.00, 'Booked', 'E003'),
('R007', '107', 'Single', 700000.00, 'Cleaning', 'E001');
SELECT * FROM Room

-- nhập dữ liệu cho Customer
INSERT INTO Customer (CustomerID, CusName, CID_PPT, CusPhone, CusEmail, DateBirth, CusAddress) VALUES
('C001', 'Nguyen Van A', 123456789, '0912345678','nguyenvana@example.com', '1985-05-15', '123 Le Loi, Hanoi'),
('C002', 'Tran Thi B',   987654321, '0987654321',  'tranthib@example.com', '1990-12-01', '456 Hoang Hoa Tham, HCM'),
('C003', 'Le Hoang C',   112233445, '0909123456',  'lehoangc@example.com', '1978-07-21', '789 Tran Hung Dao, Da Nang'),
('C004', 'Phan Minh D',  556677889, '0911223344', 'phanminhd@example.com', '1988-03-09', '321 Nguyen Van Cu, Can Tho'),
('C005', 'Vo Thi E',     998877665, '0988112233',    'vothie@example.com', '1992-10-10', '654 Hai Ba Trung, Hue'),
('C006', 'Pham Tuan F',  665544332, '0933221100', 'phamtuanf@example.com', '1983-04-04', '987 Ngo Quyen, Hai Phong'),
('C007', 'Dang Ngoc G',  443322110, '0911987654', 'dangngocg@example.com', '1995-08-18', '741 Ly Thuong Kiet, Nha Trang');
SELECT * FROM Customer

-- nhập dữ liệu cho Services
INSERT INTO Services (ServiceID, ServiceName, ServicePrice)
VALUES
('S001', 'Dining', 1200000.00),
('S002', 'Spa', 1400000.00),
('S003', 'Recreation', 720000.00),
('S004', 'Events', 24000000.00),
('S005', 'Laundry', 480000.00),
('S006', 'Transport', 2400000.00),
('S007', 'Dining', 500000.00);
SELECT * FROM Services

-- nhập dữ liệu cho Employee
INSERT INTO Employee (EmployeeID, EmpName, EmpPosition, EmpEmail, EmpPhone, StartDate) VALUES
('E001', 'Le Thanh H',   'Management',            'lethanhh@example.com',    '0908112233', '2020-01-15'),
('E002', 'Nguyen Thi I', 'Service and Support',    'nguyenthii@example.com', '0919223344', '2019-07-22'),
('E003', 'Tran Van J',   'Technical and Security', 'tranvanj@example.com',   '0920334455', '2021-03-10'),
('E004', 'Hoang Thi K',  'Management',             'hoangthik@example.com',  '0931445566', '2018-11-05'),
('E005', 'Vu Minh L',    'Service and Support',    'vuminhl@example.com',    '0942556677', '2022-04-18'),
('E006', 'Bui Quoc M',   'Technical and Security', 'buiquocm@example.com',   '0953667788', '2020-09-02'),
('E007', 'Nguyen Van N', 'Management',             'nguyenvann@example.com', '0964778899', '2019-12-20');
SELECT * FROM Employee

-- nhập dữ liệu cho Bill
INSERT INTO Bill (BillID, CustomerID, EmployeeID, Amount, PaymentMethod, PaymentDate, PaymentStatus)
VALUES
('B001', 'C001', 'E001', 1500000.00, 'Cash', '2024-08-01 10:00:00', 'Completed'),
('B002', 'C002', 'E002', 2500000.00, 'Card', '2024-08-02 14:30:00', 'Completed'),
('B003', 'C003', 'E003', 1000000.00, 'QR', '2024-08-03 09:15:00', 'Completed'),
('B004', 'C004', 'E004', 3000000.00, NULL, NULL, 'Owing'),
('B005', 'C005', 'E005', 2400000.00, NULL, NULL, 'Owing'),
('B006', 'C006', 'E006', 4500000.00, 'Cash', '2024-08-05 12:45:00', 'Completed'),
('B007', 'C007', 'E007', 2000000.00, NULL, NULL, 'Owing');
SELECT * FROM Bill

-- nhập dữ liệu cho Booking
INSERT INTO Booking (BookingID, RoomID, CustomerID, CheckInDate, CheckOutDate) VALUES
('BK01', 'R002', 'C001', '2024-08-20 14:00', '2024-08-22 12:00'),
('BK02', 'R003', 'C002', '2024-08-18 15:00', '2024-08-19 11:00'),
('BK03', 'R006', 'C003', '2024-08-25 13:00', '2024-08-27 12:00'),
('BK04', 'R005', 'C004', '2024-08-22 16:00', '2024-08-24 11:00'),
('BK05', 'R007', 'C005', '2024-08-26 12:00', '2024-08-28 10:00'),
('BK06', 'R004', 'C006', '2024-08-23 14:00', '2024-08-25 12:00'),
('BK07', 'R001', 'C007', '2024-08-21 14:00', '2024-08-23 12:00');
SELECT * FROM Booking

-- nhập dữ liệu cho ServiceUsage
INSERT INTO ServiceUsage (ServiceUsageID, ServiceID, CustomerID, Quantity, UsageDate) VALUES
('SU01', 'S001', 'C001', 2, '2024-08-20 18:00'),
('SU02', 'S002', 'C002', 1, '2024-08-18 20:00'),
('SU03', 'S003', 'C003', 3, '2024-08-25 10:00'),
('SU04', 'S004', 'C004', 1, '2024-08-22 19:00'),
('SU05', 'S005', 'C005', 2, '2024-08-26 17:00'),
('SU06', 'S006', 'C006', 1, '2024-08-23 16:00'),
('SU07', 'S007', 'C007', 2, '2024-08-21 15:00');
SELECT * FROM ServiceUsage

--KỊCH BẢN 2
  --1. Hiển thị danh sách phòng trống
SELECT RoomID, RoomNumber, RoomType, Price, Status, EmployeeID
  FROM Room
 WHERE Status = 'Available';

  --2. Kiểm tra mã khách hàng có tồn tại hay chưa
DECLARE @CustomerID CHAR(4);
DECLARE @CusID CHAR(4);
    SET @CustomerID = 'C008'; -- Thay thế bằng CustomerID cần kiểm tra

  -- Kiểm tra xem CustomerID có tồn tại trong bảng hay không
 SELECT @CusID = CustomerID
   FROM Customer
  WHERE CustomerID = @CustomerID;

     IF @CusID IS NOT NULL  --kiểm tra kết quả
  BEGIN
   PRINT 'Customer exists';
END
   ELSE
  BEGIN
    PRINT 'Customer does not exist';
END
  -- thêm khách hàng
INSERT INTO Customer (CustomerID, CusName, CID_PPT, CusPhone, CusEmail, DateBirth, CusAddress) VALUES
('C008', 'Pham Thi Minh Anh', 098989765, '0962703485','minhanh@cjsdc.com', '2005-12-23', '172 Thanh Xuan, Ha Noi')
 
 SELECT*FROM Customer

  --cập nhật hệ trạng thái phòng sau khi đặt
 UPDATE Room
    SET Status = 'Booked'
  WHERE RoomID = 'R001';

SELECT * FROM Room

--KỊCH BẢN 3: Thanh toán hóa đơn
  -- truy vấn danh sách hóa đơn chưa thanh toán
  DECLARE @CusID CHAR(4)
      SET @CusID = 'C004';  -- truyền mã khách
   SELECT BillID, CustomerID, EmployeeID, Amount, PaymentMethod, PaymentDate, PaymentStatus
     FROM Bill
    WHERE CustomerID = @CusID
      AND PaymentStatus = 'Owing';

  -- cập nhật trạng thái hóa đơn 
BEGIN TRANSACTION;
        BEGIN TRY
    DECLARE @BillID CHAR(4), @CusID CHAR(4), @EmpID CHAR(4), @Amount DECIMAL(30, 2), @PMenthod VARCHAR(25), @PDate DATETIME2, @PStatus VARCHAR(25);
    -- Đặt giá trị cho các biến
    SET @CusID = 'C004';
    SET @BillID = 'B004';
	SET @PMenthod = 'QR';
    -- Cập nhật trạng thái hóa đơn thành "Complete"
    UPDATE Bill
       SET PaymentStatus = 'Completed', 
           PaymentDate = GETDATE(),
		   PaymentMethod = 'QR'
    WHERE BillID = @BillID 
      AND CustomerID = @CusID;

    -- Kiểm tra nếu cập nhật thất bại
     IF @@ROWCOUNT = 0
  BEGIN
        -- Nếu không có bản ghi nào được cập nhật, báo lỗi và hủy bỏ giao dịch
        RAISERROR('Không tìm thấy hóa đơn với BillID và CustomerID được cung cấp.', 16, 1);
        ROLLBACK TRANSACTION;
    END ELSE
  BEGIN
        -- Nếu mọi thứ đều thành công, xác nhận giao dịch
        COMMIT TRANSACTION;
    END
END TRY
BEGIN CATCH
ROLLBACK TRANSACTION;    -- Hủy bỏ giao dịch nếu có lỗi xảy ra
    -- Hiển thị lỗi (tùy chọn)
    DECLARE @ErrorMessage NVARCHAR(4000);
        SET @ErrorMessage = ERROR_MESSAGE();
  RAISERROR(@ErrorMessage, 16, 1);
END CATCH;

 SELECT * FROM Bill


-- KỊCH BẢN 4: Quản lý dịch vụ
  -- Kiểm tra xem dịch vụ nếu chưa có thì mới thêm dv
       -- trường hợp thêm thành công
        IF NOT EXISTS (
    SELECT 1 
      FROM Services 
     WHERE ServiceName = 'Childcare'
                      )
  BEGIN
    INSERT INTO Services (ServiceID, ServiceName, ServicePrice)
         VALUES ('S008', 'Childcarre', 500000.00);
    END
  ELSE
    BEGIN
    -- Notify if service already exists (optional)
    PRINT 'This service already exists';
      END;

	   -- trường hợp thêm không thành công
        IF NOT EXISTS (
    SELECT 1 
      FROM Services 
     WHERE ServiceName = 'Spa'
                      )
  BEGIN
    INSERT INTO Services (ServiceID, ServiceName, ServicePrice)
         VALUES ('S009', 'Spa', 500000.00);
    END
  ELSE
    BEGIN
    -- Notify if service already exists (optional)
    PRINT 'This service already exists';
      END;
SELECT * FROM Services

      -- sửa dịch vụ
	  -- Cập nhật thông tin dịch vụ trong cơ sở dữ liệu
  UPDATE Services
     SET ServicePrice = 5000000.00
   WHERE ServiceName = 'Laundry'; 
SELECT * FROM Services
 
      -- xóa dịch vụ
	  -- Xóa một dịch vụ khỏi cơ sở dữ liệu
-- Kiểm tra xem dịch vụ có đang được khách hàng sử dụng hay không
CREATE TRIGGER trg_checkSUsage
           ON Services
INSTEAD OF DELETE
           AS
BEGIN
    DECLARE @ServiceID CHAR(4);
     SELECT @ServiceID = ServiceID 
       FROM deleted;

    IF EXISTS (
        SELECT 1 
          FROM ServiceUsage 
         WHERE ServiceID = @ServiceID 
    )
    BEGIN
        RAISERROR('The service cannot be deleted because there are customers using the service.', 16, 1);
        ROLLBACK TRANSACTION;
      END
     ELSE
    BEGIN
        DELETE FROM Services
              WHERE ServiceID = @ServiceID;
    END
END;

      -- gọi trigger
      DELETE FROM Services
            WHERE ServiceID = 'S008';  -- truyền vào id muốn xóa
SELECT * FROM Services


--KỊCH BẢN 5: Xem báo cáo doanh thu
   -- doanh thu theo ngày
CREATE PROCEDURE p_dayRevenue
                 @RevenueDate DATE
   AS
BEGIN
    -- Tính doanh thu từ phòng trong ngày
    DECLARE @RoomRevenue DECIMAL(19, 2) = (
     SELECT ISNULL(SUM(r.Price), 0)
       FROM Booking b
       JOIN Room r 
	     ON b.RoomID = r.RoomID
      WHERE CAST(b.CheckInDate AS DATE) = @RevenueDate
                                            );
    -- Tính doanh thu từ dịch vụ trong ngày
    DECLARE @ServiceRevenue DECIMAL(19, 2) = (
     SELECT ISNULL(SUM(su.Quantity * s.ServicePrice), 0)
       FROM ServiceUsage su
       JOIN Services s 
	     ON su.ServiceID = s.ServiceID
      WHERE CAST(su.UsageDate AS DATE) = @RevenueDate
                                              );
    -- Tính tổng doanh thu
    DECLARE @TotalRevenue DECIMAL(19, 2) = @RoomRevenue + @ServiceRevenue;

    -- Hiển thị kết quả
     SELECT @RevenueDate    AS RevenueDate,
            @RoomRevenue    AS RoomRevenue,
            @ServiceRevenue AS ServiceRevenue,
            @TotalRevenue   AS TotalRevenue;
END;
   --gọi hàm
       EXEC p_dayRevenue '2024-08-18';

   -- doanh thu theo tháng
CREATE PROCEDURE p_MonthRevenue
                    @Year INT,
                    @Month INT
    AS
 BEGIN
    -- tính doanh thu từ phòng trong tháng
       DECLARE @RoomRevenue DECIMAL(19, 2) = (
        SELECT ISNULL(SUM(r.Price), 0)
          FROM Booking b
          JOIN Room r 
		    ON b.RoomID = r.RoomID
         WHERE YEAR(b.CheckInDate) = @Year 
		   AND MONTH(b.CheckInDate) = @Month
                                              );
    -- tính doanh thu từ dịch vụ trong tháng
       DECLARE @ServiceRevenue DECIMAL(19, 2) = (
        SELECT ISNULL(SUM(su.Quantity * s.ServicePrice), 0)
          FROM ServiceUsage su
          JOIN Services s 
		    ON su.ServiceID = s.ServiceID
         WHERE YEAR(su.UsageDate) = @Year 
		   AND MONTH(su.UsageDate) = @Month
                                                 );
    -- Tính tổng doanh thu
       DECLARE @TotalRevenue DECIMAL(19, 2) = @RoomRevenue + @ServiceRevenue;
    -- Hiển thị kết quả
        SELECT 
        @Year           AS Year,
        @Month          AS Month,
        @RoomRevenue    AS RoomRevenue,
        @ServiceRevenue AS ServiceRevenue,
        @TotalRevenue   AS TotalRevenue;
  END;
    -- gọi hàm
         EXEC p_MonthRevenue 2024, 8;
   -- hàm tính doanh thu trong 1 năm
   CREATE PROCEDURE p_YearRevenue
                    @Year INT
    AS
 BEGIN
    -- tính doanh thu từ phòng trong năm
       DECLARE @RoomRevenue DECIMAL(19, 2) = (
        SELECT ISNULL(SUM(r.Price), 0)
          FROM Booking b
          JOIN Room r 
		    ON b.RoomID = r.RoomID
         WHERE YEAR(b.CheckInDate) = @Year 
                                              );
    -- tính doanh thu từ dịch vụ trong năm
       DECLARE @ServiceRevenue DECIMAL(19, 2) = (
        SELECT ISNULL(SUM(su.Quantity * s.ServicePrice), 0)
          FROM ServiceUsage su
          JOIN Services s 
		    ON su.ServiceID = s.ServiceID
         WHERE YEAR(su.UsageDate) = @Year 
                                                 );
    -- Tính tổng doanh thu
       DECLARE @TotalRevenue DECIMAL(19, 2) = @RoomRevenue + @ServiceRevenue;
    -- Hiển thị kết quả
        SELECT 
        @Year           AS Year,
        @RoomRevenue    AS RoomRevenue,
        @ServiceRevenue AS ServiceRevenue,
        @TotalRevenue   AS TotalRevenue;
  END;
    -- gọi hàm
         EXEC p_YearRevenue 2024;


 --TRUY VẤN THEO CHỨC NĂNG
-- trigger cập nhật trạng thái phòng khi tạo hoặc xóa đặt phòng
CREATE TRIGGER trg_AfterInsert_Booking
ON Booking
AFTER INSERT
AS
BEGIN
    UPDATE Room
    SET Status = 'Booked'
    WHERE RoomID IN (SELECT RoomID FROM INSERTED);
END;
-- xóa đặt phòng
CREATE TRIGGER trg_AfterDelete_Booking
ON Booking
AFTER DELETE
AS
BEGIN
    UPDATE Room
    SET Status = 'Available'
    WHERE RoomID IN (SELECT RoomID FROM DELETED);
END;

-- trigger tính tổng tiền trong hóa đơn dựa trên việc sử dụng dịch vụ
CREATE TRIGGER trg_AfterInsert_ServiceUsage
ON ServiceUsage
AFTER INSERT
AS
BEGIN
    DECLARE @CustomerID CHAR(4);
    DECLARE @ServicePrice DECIMAL(19,4);
    DECLARE @Quantity INT;
    
    SELECT @CustomerID = CustomerID, @ServicePrice = ServicePrice, @Quantity = Quantity
    FROM INSERTED
    JOIN Services ON Services.ServiceID = INSERTED.ServiceID;

    UPDATE Bill
    SET Amount = Amount + (@ServicePrice * @Quantity)
    WHERE CustomerID = @CustomerID AND PaymentStatus = 'Pending';
END;

-- trigger ngăn chặn đặt phòng trùng lặp
CREATE TRIGGER trg_BeforeInsert_Booking
ON Booking
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1 
        FROM Booking 
        WHERE RoomID = (SELECT RoomID FROM INSERTED) 
        AND (
            (CheckInDate BETWEEN (SELECT CheckInDate FROM INSERTED) AND (SELECT CheckOutDate FROM INSERTED))
            OR
            (CheckOutDate BETWEEN (SELECT CheckInDate FROM INSERTED) AND (SELECT CheckOutDate FROM INSERTED))
        )
    )
    BEGIN
        RAISERROR('Room is already booked for the selected dates.', 16, 1);
    END
    ELSE
    BEGIN
        INSERT INTO Booking(RoomID, CustomerID, CheckInDate, CheckOutDate)
        SELECT RoomID, CustomerID, CheckInDate, CheckOutDate FROM INSERTED;
    END
END;
 

-- hàm tạo đơn thanh toán
CREATE PROCEDURE sp_CreateBill
    @CustomerID CHAR(4),
    @EmployeeID CHAR(4)
AS
BEGIN
    DECLARE @Amount DECIMAL(19, 4);
    
    -- Tính tổng chi phí phòng
    SELECT @Amount = SUM(Price) 
    FROM Booking
    JOIN Room ON Booking.RoomID = Room.RoomID
    WHERE CustomerID = @CustomerID;

    -- Tính tổng chi phí dịch vụ
    SELECT @Amount = @Amount + SUM(Quantity * ServicePrice)
    FROM ServiceUsage
    JOIN Services ON ServiceUsage.ServiceID = Services.ServiceID
    WHERE CustomerID = @CustomerID;
    
    -- Tạo hóa đơn
    INSERT INTO Bill (BillID, CustomerID, EmployeeID, Amount, PaymentMethod, PaymentDate, PaymentStatus)
    VALUES (NEWID(), @CustomerID, @EmployeeID, @Amount, 'Pending', GETDATE(), 'Pending');
END;


-- hàm kiểm tra phòng trống
CREATE PROCEDURE sp_CheckRoomAvailability
    @RoomID CHAR(4),
    @CheckInDate DATETIME2,
    @CheckOutDate DATETIME2
AS
BEGIN
    IF EXISTS (
        SELECT 1 
        FROM Booking 
        WHERE RoomID = @RoomID 
        AND (
            (CheckInDate BETWEEN @CheckInDate AND @CheckOutDate)
            OR
            (CheckOutDate BETWEEN @CheckInDate AND @CheckOutDate)
        )
    )
    BEGIN
        RAISERROR('Room is not available for the selected dates.', 16, 1);
    END
    ELSE
    BEGIN
        PRINT 'Room is available for booking.';
    END
END;

-- trigger kiểm tra trạng thái thanh toán
CREATE TRIGGER trg_AfterUpdate_BillStatus
ON Bill
AFTER UPDATE
AS
BEGIN
    IF UPDATE(PaymentStatus)
    BEGIN
        UPDATE ServiceUsage
        SET UsageDate = GETDATE()
        WHERE CustomerID = (SELECT CustomerID FROM INSERTED)
        AND EXISTS (
            SELECT 1 
            FROM Bill
            WHERE Bill.CustomerID = ServiceUsage.CustomerID
            AND Bill.PaymentStatus = 'Completed'
        );
    END
END;
 

-- hàm truy vấn danh sách khách hàng đặt phòng theo ngày tháng
CREATE PROCEDURE p_CusBookingDate
                 @BookingDate DATETIME2
   AS
BEGIN
    SELECT c.CustomerID, c.CusName, c.CusPhone, c.CusEmail, b.CheckInDate, b.CheckOutDate
      FROM Booking b
      JOIN Customer c
	    ON b.CustomerID = c.CustomerID
     WHERE CAST(B.CheckInDate AS DATE) = CAST(@BookingDate AS DATE);
 END;

    --gọi hàm
	EXEC p_CusBookingDate @BookingDate = '2024-08-26';



-- hàm thống kê số lượng phòng đặt theo loại phòng
CREATE PROCEDURE p_RoomBookingType
   AS
BEGIN
    SELECT r.RoomType, COUNT(b.BookingID) AS NumberOfBookings
      FROM Booking b
      JOIN Room r
	    ON b.RoomID = R.RoomID
  GROUP BY r.RoomType;
 END;
   --gọi hàm
   EXEC p_RoomBookingType;


-- hàm time kiếm phòng trống theo thời gian
CREATE PROCEDURE p_AvailableRoom
                 @CheckInDate DATETIME2,
                 @CheckOutDate DATETIME2
   AS
BEGIN
    SELECT r.RoomID, r.RoomNumber, r.RoomType, r.Price, r.Status
      FROM Room r
     WHERE r.RoomID NOT IN ( SELECT b.RoomID 
                               FROM Booking b
							  WHERE (b.CheckInDate BETWEEN @CheckInDate AND @CheckOutDate)
                                 OR (b.CheckOutDate BETWEEN @CheckInDate AND @CheckOutDate)
                           )
      AND r.Status = 'Available';
  END;
     --gọi hàm không khai báo trước
	 EXEC p_AvailableRoom 
	      @CheckInDate = '2024-09-01', 
		  @CheckOutDate = '2024-09-05';


-- hàm quản lý thông tin dịch vụ khách hàng sử dụng 
CREATE PROCEDURE p_CusServiceUsage
                 @CustomerID CHAR(4)
  AS
BEGIN
    SELECT c.CusName, s.ServiceName, su.Quantity, su.UsageDate
      FROM ServiceUsage su
      JOIN Customer c
	    ON su.CustomerID = c.CustomerID
      JOIN Services s
	    ON su.ServiceID = s.ServiceID
     WHERE su.CustomerID = @CustomerID;
 END;
     -- gọi hàm
	    EXECUTE p_CusServiceUsage 'C006';  -- truyền id khách tùy í

-- hàm báo cáo danh sách khách hàng sử dụng nhiều dịch vụ nhất
CREATE PROCEDURE p_TopCusService
   AS
BEGIN
    SELECT c.CustomerID, c.CusName, COUNT(su.ServiceUsageID) AS NumberOfServicesUsed
      FROM  ServiceUsage su
      JOIN Customer c 
	    ON su.CustomerID = c.CustomerID
  GROUP BY c.CustomerID, c.CusName
  ORDER BY NumberOfServicesUsed DESC;
  END;
   -- gọi hàm
   EXECUTE p_TopCusService;



-- hàm tính tổng doanh thu từ dịch vụ theo thời gian
CREATE PROCEDURE p_TotalServiceRevenue
                 @StartDate DATETIME2,
                 @EndDate DATETIME2
   AS
BEGIN
    SELECT SUM(s.ServicePrice * su.Quantity) AS TotalRevenue
      FROM ServiceUsage su
      JOIN Services s 
	    ON su.ServiceID = s.ServiceID
     WHERE su.UsageDate BETWEEN @StartDate AND @EndDate;
  END;
     --gọi hàm không khai báo trước
	 EXEC p_TotalServiceRevenue @StartDate = '2024-08-01', @EndDate = '2024-08-31';


-- hàm quản lý thông tin khách hàng thường xuyên đặt phòng
CREATE PROCEDURE p_Customers
   AS
BEGIN
    SELECT c.CustomerID, c.CusName, COUNT(B.BookingID) AS NumberOfBookings
      FROM Booking b
      JOIN Customer c 
	    ON b.CustomerID = c.CustomerID
  GROUP BY c.CustomerID, c.CusName
    HAVING COUNT(b.BookingID) > 2 --nếu khách hàng có nhiều hơn 2 lần đặt phòng là khách hàng thường xuyên
  ORDER BY NumberOfBookings
     DESC;
 END;
     -- gọi hàm không cần khai báo
	 EXECUTE p_Customers;


-- hàm danh sách có doanh thu cao nhất
CREATE PROCEDURE p_TopRevenueRooms
   AS
BEGIN
    SELECT r.RoomID, r.RoomNumber, r.RoomType, SUM(R.Price) AS TotalRevenue
      FROM Booking b
      JOIN Room r
	    ON b.RoomID = r.RoomID
  GROUP BY r.RoomID, r.RoomNumber, r.RoomType
  ORDER BY TotalRevenue
      DESC;
  END;
     --gọi hàm không cần khai báo trước
	 EXECUTE p_TopRevenueRooms;

