CREATE DATABASE RideSyncDB;
USE RideSyncDB;
GO

-- 1. Rider Table
CREATE TABLE Rider (
    RiderID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Phone NVARCHAR(20) NOT NULL
);


-- 2. Vehicle Table
CREATE TABLE Vehicle (
    VehicleID INT IDENTITY(1,1) PRIMARY KEY,
    PlateNumber NVARCHAR(20) NOT NULL UNIQUE,
    Model NVARCHAR(50) NOT NULL
);

-- 3. Driver Table
CREATE TABLE Driver (
    DriverID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    VehicleID INT,
    Status NVARCHAR(20) NOT NULL DEFAULT 'Offline'
);

-- 4. LocationPing Table
CREATE TABLE LocationPing (
    PingID BIGINT IDENTITY(1,1) PRIMARY KEY,
    DriverID INT NOT NULL,
    Latitude DECIMAL(9,6) NOT NULL,
    Longitude DECIMAL(9,6) NOT NULL,
    RecordedAt DATETIME2(6) NOT NULL,
    FOREIGN KEY (DriverID) REFERENCES Driver(DriverID)
);

-- Index for faster location searches
CREATE INDEX IX_LocationPing_Driver_RecordedAt
ON LocationPing(DriverID, RecordedAt);

-- 5. Trip Table
CREATE TABLE Trip (
    TripID INT IDENTITY(1,1) PRIMARY KEY,
    RiderID INT NOT NULL,
    DriverID INT,
    RequestedAt DATETIME2(6) NOT NULL,
    MatchedAt DATETIME2(6),
    Status NVARCHAR(20) NOT NULL DEFAULT 'Requested',
    Fare DECIMAL(10,2),
    FOREIGN KEY (RiderID) REFERENCES Rider(RiderID),
    FOREIGN KEY (DriverID) REFERENCES Driver(DriverID)
);

-- 6. Rating Table
CREATE TABLE Rating (
    RatingID INT IDENTITY(1,1) PRIMARY KEY,
    TripID INT NOT NULL,
    Stars INT NOT NULL CHECK (Stars BETWEEN 1 AND 5),
    Comment NVARCHAR(200),
    FOREIGN KEY (TripID) REFERENCES Trip(TripID)
);


USE RideSyncDB;

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';