USE RideSyncDB;
GO

-- ============================================
-- S1-T4: INSERT SAMPLE DATA
-- ============================================

-- 1. INSERT 10 RIDERS

INSERT INTO Rider (FirstName, LastName, Phone)
VALUES
('Swetha', 'Mani', '9000000001'),
('Priya', 'Rajan', '9000000002'),
('Arun', 'Kumar', '9000000003'),
('Divya', 'Selvan', '9000000004'),
('Kavin', 'Ravi', '9000000005'),
('Meena', 'Kumar', '9000000006'),
('Vijay', 'Prakash', '9000000007'),
('Anitha', 'Ravi', '9000000008'),
('Rahul', 'Raj', '9000000009'),
('Kavya', 'Mohan', '9000000010');


-- 2. INSERT 10 VEHICLES

INSERT INTO Vehicle (PlateNumber, Model)
VALUES
('TN01AB1001', 'Swift'),
('TN01AB1002', 'Dzire'),
('TN02AB1003', 'Innova'),
('TN02AB1004', 'Baleno'),
('TN03AB1005', 'WagonR'),
('TN03AB1006', 'Ertiga'),
('TN04AB1007', 'i20'),
('TN04AB1008', 'Creta'),
('TN05AB1009', 'Tiago'),
('TN05AB1010', 'Nexon');


-- 3. INSERT 10 DRIVERS

INSERT INTO Driver
(FirstName, LastName, VehicleID, Status)
VALUES
('Suresh', 'Kumar', 1, 'Online'),
('Ramesh', 'Babu', 2, 'Online'),
('Murugan', 'Ravi', 3, 'Online'),
('Karthik', 'Raj', 4, 'Online'),
('Praveen', 'Mani', 5, 'Online'),
('Balaji', 'Vel', 6, 'Offline'),
('Satheesh', 'Kannan', 7, 'Online'),
('Ganesh', 'Rajan', 8, 'Offline'),
('Selvam', 'Mohan', 9, 'Online'),
('Mahesh', 'Prakash', 10, 'Online');


-- 4. INSERT 200 LOCATION PING RECORDS
-- 10 Drivers x 20 Location Updates = 200 Records

DECLARE @i INT = 1;
DECLARE @BaseTime DATETIME2(6) = DATEADD(MINUTE, -10, SYSDATETIME());

WHILE @i <= 200
BEGIN
    INSERT INTO LocationPing
    (DriverID, Latitude, Longitude, RecordedAt)
    VALUES
    (
        ((@i - 1) % 10) + 1,
        13.082700 + (@i * 0.00001),
        80.270700 + (@i * 0.00001),
        DATEADD(SECOND, ((@i - 1) / 10) * 3, @BaseTime)
    );

    SET @i = @i + 1;
END;


-- 5. INSERT 10 TRIPS

DECLARE @RequestedTime DATETIME2(6) = DATEADD(MINUTE, -30, SYSDATETIME());
DECLARE @MatchedTime DATETIME2(6) = DATEADD(SECOND, 2, @RequestedTime);

INSERT INTO Trip
(RiderID, DriverID, RequestedAt, MatchedAt, Status, Fare)
VALUES
(1, 1, @RequestedTime, @MatchedTime, 'Completed', 150),
(2, 2, @RequestedTime, @MatchedTime, 'Completed', 200),
(3, 3, @RequestedTime, @MatchedTime, 'Completed', 250),
(4, 4, @RequestedTime, @MatchedTime, 'Completed', 180),
(5, 5, @RequestedTime, @MatchedTime, 'Completed', 300),
(6, 6, @RequestedTime, @MatchedTime, 'Completed', 120),
(7, 7, @RequestedTime, @MatchedTime, 'Completed', 220),
(8, 8, @RequestedTime, @MatchedTime, 'Completed', 350),
(9, 9, @RequestedTime, @MatchedTime, 'Completed', 280),
(10, 10, @RequestedTime, @MatchedTime, 'Completed', 190);


-- 6. INSERT 10 RATINGS

INSERT INTO Rating (TripID, Stars, Comment)
VALUES
(1, 5, 'Excellent ride'),
(2, 4, 'Good service'),
(3, 5, 'Comfortable journey'),
(4, 3, 'Average experience'),
(5, 4, 'Good driver'),
(6, 5, 'Friendly driver'),
(7, 4, 'Safe journey'),
(8, 2, 'Delayed pickup'),
(9, 5, 'Excellent service'),
(10, 4, 'Satisfied');


-- ============================================
-- DISPLAY ALL TABLE RECORDS
-- ============================================

SELECT * FROM Rider;

SELECT * FROM Vehicle;

SELECT * FROM Driver;

SELECT * FROM LocationPing;

SELECT * FROM Trip;

SELECT * FROM Rating;


-- ============================================
-- VERIFY RECORD COUNT FOR EACH TABLE
-- ============================================

SELECT 'Rider' AS TableName, COUNT(*) AS TotalRecords 
FROM Rider

UNION ALL

SELECT 'Vehicle', COUNT(*) 
FROM Vehicle

UNION ALL

SELECT 'Driver', COUNT(*) 
FROM Driver

UNION ALL

SELECT 'LocationPing', COUNT(*) 
FROM LocationPing

UNION ALL

SELECT 'Trip', COUNT(*) 
FROM Trip

UNION ALL

SELECT 'Rating', COUNT(*) 
FROM Rating;


-- ============================================
-- VERIFY TOTAL RECORDS IN DATABASE
-- ============================================

SELECT
    (SELECT COUNT(*) FROM Rider) +
    (SELECT COUNT(*) FROM Vehicle) +
    (SELECT COUNT(*) FROM Driver) +
    (SELECT COUNT(*) FROM LocationPing) +
    (SELECT COUNT(*) FROM Trip) +
    (SELECT COUNT(*) FROM Rating)
AS TotalDatabaseRecords;