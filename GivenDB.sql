CREATE DATABASE CarWashDB;
GO

USE CarWashDB;
GO

---------------------------------------------------
-- 1. CUSTOMER TIERS
---------------------------------------------------

CREATE TABLE CustomerTiers
(
    TierID INT PRIMARY KEY IDENTITY(1,1),

    TierName NVARCHAR(50) NOT NULL UNIQUE,

    MinBookings INT DEFAULT 0,

    DiscountPercent DECIMAL(5,2) DEFAULT 0,

    PriorityLevel INT DEFAULT 1
);
GO

---------------------------------------------------
-- 2. CUSTOMERS
---------------------------------------------------

CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY IDENTITY(1,1),

    FullName NVARCHAR(100) NOT NULL,

    PhoneNumber NVARCHAR(20) NOT NULL UNIQUE,

    Email NVARCHAR(100) UNIQUE,

    Address NVARCHAR(255),

    TierID INT NOT NULL,

    TotalBookings INT DEFAULT 0,

    CreatedAt DATETIME DEFAULT GETDATE(),

    Status BIT DEFAULT 1,

    CONSTRAINT FK_Customers_Tiers
        FOREIGN KEY (TierID)
        REFERENCES CustomerTiers(TierID)
);
GO

---------------------------------------------------
-- 3. VEHICLES
---------------------------------------------------

CREATE TABLE Vehicles
(
    VehicleID INT PRIMARY KEY IDENTITY(1,1),

    CustomerID INT NOT NULL,

    LicensePlate NVARCHAR(20) NOT NULL UNIQUE,

    Brand NVARCHAR(50),

    Model NVARCHAR(50),

    Color NVARCHAR(30),

    CreatedAt DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Vehicles_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID)
);
GO

---------------------------------------------------
-- 4. BOOKINGS
---------------------------------------------------

CREATE TABLE Bookings
(
    BookingID INT PRIMARY KEY IDENTITY(1,1),

    CustomerID INT NOT NULL,

    VehicleID INT NOT NULL,

    BookingDate DATETIME NOT NULL,

    ServiceType NVARCHAR(100),

    BookingStatus NVARCHAR(30)
        DEFAULT 'Pending',

    Notes NVARCHAR(255),

    CreatedAt DATETIME DEFAULT GETDATE(),

    CONSTRAINT FK_Bookings_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    CONSTRAINT FK_Bookings_Vehicles
        FOREIGN KEY (VehicleID)
        REFERENCES Vehicles(VehicleID)
);
GO

---------------------------------------------------
-- INSERT DEFAULT TIERS
---------------------------------------------------

INSERT INTO CustomerTiers
(
    TierName,
    MinBookings,
    DiscountPercent,
    PriorityLevel
)
VALUES
('Member', 0, 0, 1),
('Silver', 5, 5, 2),
('Gold', 15, 10, 3),
('Platinum', 30, 15, 4);
GO

---------------------------------------------------
-- SAMPLE DATA
---------------------------------------------------

INSERT INTO Customers
(
    FullName,
    PhoneNumber,
    Email,
    Address,
    TierID
)
VALUES
(
    'Nguyen Van A',
    '0901234567',
    'vana@gmail.com',
    'Ho Chi Minh City',
    1
),
(
    'Tran Thi B',
    '0912345678',
    'thib@gmail.com',
    'Da Nang',
    2
);
GO

INSERT INTO Vehicles
(
    CustomerID,
    LicensePlate,
    Brand,
    Model,
    Color
)
VALUES
(1, '51A-12345', 'Toyota', 'Vios', 'White'),
(1, '51G-67890', 'Honda', 'City', 'Black'),
(2, '43A-99999', 'Mazda', 'CX5', 'Red');
GO

INSERT INTO Bookings
(
    CustomerID,
    VehicleID,
    BookingDate,
    ServiceType,
    BookingStatus
)
VALUES
(
    1,
    1,
    '2026-05-20 08:00:00',
    'Premium Wash',
    'Completed'
),
(
    2,
    3,
    '2026-05-21 10:30:00',
    'Interior Cleaning',
    'Pending'
);
GO

---------------------------------------------------
-- USEFUL QUERIES
---------------------------------------------------

-- View customers with tier

SELECT
    C.CustomerID,
    C.FullName,
    C.PhoneNumber,
    T.TierName
FROM Customers C
JOIN CustomerTiers T
    ON C.TierID = T.TierID;
GO

---------------------------------------------------

-- View vehicles of a customer

SELECT
    C.FullName,
    V.LicensePlate,
    V.Brand,
    V.Model
FROM Vehicles V
JOIN Customers C
    ON V.CustomerID = C.CustomerID;
GO

---------------------------------------------------

-- View booking history

SELECT
    B.BookingID,
    C.FullName,
    V.LicensePlate,
    B.BookingDate,
    B.ServiceType,
    B.BookingStatus
FROM Bookings B
JOIN Customers C
    ON B.CustomerID = C.CustomerID
JOIN Vehicles V
    ON B.VehicleID = V.VehicleID
ORDER BY B.BookingDate DESC;
GO

---------------------------------------------------
-- INDEXES
---------------------------------------------------

CREATE INDEX IDX_Vehicles_LicensePlate
ON Vehicles(LicensePlate);

CREATE INDEX IDX_Bookings_Date
ON Bookings(BookingDate);
GO