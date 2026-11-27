-- CREATE DATABASE eko_ride_db;

USE eko_ride_db;

CREATE TABLE Drivers (
    DriverID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Rating DECIMAL(3,2) DEFAULT 0.00,
    TotalRides INT DEFAULT 0
);

CREATE TABLE Riders (
    RiderID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    City VARCHAR(100) NOT NULL
);

CREATE TABLE Rides (
    RideID INT AUTO_INCREMENT PRIMARY KEY,
    DriverID INT NOT NULL,
    RiderID INT NOT NULL,
    Fare DECIMAL(10,2) NOT NULL,
    Rating DECIMAL(3,2),
    DistanceKM DECIMAL(8,2) NOT NULL,

    CONSTRAINT fk_ride_driverTables
        FOREIGN KEY (DriverID)
        REFERENCES Drivers(DriverID),my

    CONSTRAINT fk_ride_rider
        FOREIGN KEY (RiderID)
        REFERENCES Riders(RiderID)
);

CREATE TABLE Payments (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    RideID INT NOT NULL UNIQUE,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod VARCHAR(30) NOT NULL,

    CONSTRAINT fk_payment_ride
        FOREIGN KEY (RideID)
        REFERENCES Rides(RideID)
);


