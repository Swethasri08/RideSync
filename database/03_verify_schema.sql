USE RideSyncDB;
GO

-- ============================================
-- 1. UNIQUE CONSTRAINT
-- ============================================

-- Valid: New plate number
BEGIN TRANSACTION;

INSERT INTO Vehicle (PlateNumber, Model)
VALUES ('TN99AB9999', 'BMW');

ROLLBACK;


-- Invalid: Duplicate plate number
INSERT INTO Vehicle (PlateNumber, Model)
VALUES ('TN01AB1001', 'Audi');
GO


-- ============================================
-- 2. CHECK CONSTRAINT
-- ============================================

-- Valid: Rating between 1 and 5
BEGIN TRANSACTION;

INSERT INTO Rating (TripID, Stars, Comment)
VALUES (1, 5, 'Excellent');

ROLLBACK;


-- Invalid: Rating greater than 5
INSERT INTO Rating (TripID, Stars, Comment)
VALUES (1, 6, 'Invalid Rating');
GO


-- Invalid: Rating less than 1
INSERT INTO Rating (TripID, Stars, Comment)
VALUES (1, 0, 'Invalid Rating');
GO


-- ============================================
-- 3. DEFAULT CONSTRAINT - DRIVER
-- ============================================

-- Valid: Status automatically becomes Offline
BEGIN TRANSACTION;

INSERT INTO Driver (FirstName, LastName, VehicleID)
VALUES ('Test', 'Driver', 1);

SELECT * FROM Driver
WHERE DriverID = SCOPE_IDENTITY();

ROLLBACK;


-- Invalid: Explicit NULL status
INSERT INTO Driver (FirstName, LastName, VehicleID, Status)
VALUES ('Test', 'Driver', 1, NULL);
GO


-- ============================================
-- 4. DEFAULT CONSTRAINT - TRIP
-- ============================================

-- Valid: Status automatically becomes Requested
BEGIN TRANSACTION;

INSERT INTO Trip (RiderID, RequestedAt)
VALUES (1, GETDATE());

SELECT * FROM Trip
WHERE TripID = SCOPE_IDENTITY();

ROLLBACK;


-- Invalid: Explicit NULL status
INSERT INTO Trip (RiderID, RequestedAt, Status)
VALUES (1, GETDATE(), NULL);
GO


-- ============================================
-- 5. FOREIGN KEY - LOCATIONPING AND DRIVER
-- ============================================

-- Valid: Existing DriverID
BEGIN TRANSACTION;

INSERT INTO LocationPing
(DriverID, Latitude, Longitude, RecordedAt)
VALUES (1, 13.082700, 80.270700, GETDATE());

ROLLBACK;


-- Invalid: Nonexistent DriverID
INSERT INTO LocationPing
(DriverID, Latitude, Longitude, RecordedAt)
VALUES (9999, 13.082700, 80.270700, GETDATE());
GO


-- ============================================
-- 6. FOREIGN KEY - TRIP AND RIDER
-- ============================================

-- Valid: Existing RiderID
BEGIN TRANSACTION;

INSERT INTO Trip (RiderID, DriverID, RequestedAt)
VALUES (1, 1, GETDATE());

ROLLBACK;


-- Invalid: Nonexistent RiderID
INSERT INTO Trip (RiderID, DriverID, RequestedAt)
VALUES (9999, 1, GETDATE());
GO


-- ============================================
-- 7. FOREIGN KEY - TRIP AND DRIVER
-- ============================================

-- Valid: Existing DriverID
BEGIN TRANSACTION;

INSERT INTO Trip (RiderID, DriverID, RequestedAt)
VALUES (1, 1, GETDATE());

ROLLBACK;


-- Invalid: Nonexistent DriverID
INSERT INTO Trip (RiderID, DriverID, RequestedAt)
VALUES (1, 9999, GETDATE());
GO


-- ============================================
-- 8. FOREIGN KEY - RATING AND TRIP
-- ============================================

-- Valid: Existing TripID
BEGIN TRANSACTION;

INSERT INTO Rating (TripID, Stars, Comment)
VALUES (1, 5, 'Good');

ROLLBACK;


-- Invalid: Nonexistent TripID
INSERT INTO Rating (TripID, Stars, Comment)
VALUES (9999, 5, 'Invalid Trip');
GO


-- ============================================
-- 9. VERIFY ALL TABLE STRUCTURES
-- ============================================

EXEC sp_help 'Rider';
EXEC sp_help 'Vehicle';
EXEC sp_help 'Driver';
EXEC sp_help 'LocationPing';
EXEC sp_help 'Trip';
EXEC sp_help 'Rating';


-- ============================================
-- 10. VERIFY LOCATIONPING INDEX
-- ============================================

EXEC sp_helpindex 'LocationPing';

-- ============================================
-- Driver Default Status
-- ============================================

BEGIN TRANSACTION;

INSERT INTO Driver (FirstName, LastName, VehicleID)
VALUES ('Test', 'Driver', 1);

SELECT * FROM Driver
WHERE DriverID = SCOPE_IDENTITY();

ROLLBACK;

-- ============================================
-- Trip Default Status
-- ============================================

BEGIN TRANSACTION;

INSERT INTO Trip (RiderID, RequestedAt)
VALUES (1, GETDATE());

SELECT * FROM Trip
WHERE TripID = SCOPE_IDENTITY();

ROLLBACK;


-- ============================================
-- verify the original record count:
-- ============================================
SELECT
    (SELECT COUNT(*) FROM Rider) +
    (SELECT COUNT(*) FROM Vehicle) +
    (SELECT COUNT(*) FROM Driver) +
    (SELECT COUNT(*) FROM LocationPing) +
    (SELECT COUNT(*) FROM Trip) +
    (SELECT COUNT(*) FROM Rating)
AS TotalRecords;
