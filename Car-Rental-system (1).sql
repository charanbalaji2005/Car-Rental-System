CREATE DATABASE IF NOT EXISTS CarRentalSystem;
USE CarRentalSystem;

CREATE TABLE CUSTOMER (
    CustomerID VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(15),
    Email VARCHAR(100),
    License_No VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE BRANCH (
    BranchID VARCHAR(10) PRIMARY KEY,
    Location VARCHAR(100),
    Contact_No VARCHAR(15)
);

CREATE TABLE VEHICLE (
    VehicleID VARCHAR(10) PRIMARY KEY,
    Make VARCHAR(50) NOT NULL,
    Model VARCHAR(50) NOT NULL,
    Year INT,
    Daily_Rate DECIMAL(10, 2) NOT NULL,
    Status VARCHAR(20),
    BranchID VARCHAR(10),
    FOREIGN KEY (BranchID) REFERENCES BRANCH(BranchID)
);

CREATE TABLE BOOKING (
    BookingID VARCHAR(10) PRIMARY KEY,
    CustomerID VARCHAR(10),
    VehicleID VARCHAR(10),
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Total_Amount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES CUSTOMER(CustomerID),
    FOREIGN KEY (VehicleID) REFERENCES VEHICLE(VehicleID)
);

CREATE TABLE PAYMENT (
    PaymentID VARCHAR(10) PRIMARY KEY,
    BookingID VARCHAR(10) UNIQUE,
    Amount DECIMAL(10, 2) NOT NULL,
    Payment_Date DATE NOT NULL,
    Method VARCHAR(20),
    FOREIGN KEY (BookingID) REFERENCES BOOKING(BookingID)
);

CREATE TABLE AUDIT_LOG (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    TableName VARCHAR(50),
    ActionType VARCHAR(20),
    RecordID VARCHAR(50),
    ChangeDescription VARCHAR(255),
    ChangeDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER Track_Vehicle_Status_Change
AFTER UPDATE ON VEHICLE
FOR EACH ROW
BEGIN
    IF OLD.Status != NEW.Status THEN
        INSERT INTO AUDIT_LOG (TableName, ActionType, RecordID, ChangeDescription)
        VALUES ('VEHICLE', 'UPDATE', NEW.VehicleID, CONCAT('Status changed from ', OLD.Status, ' to ', NEW.Status));
    END IF;
END; //

CREATE TRIGGER Track_New_Booking
AFTER INSERT ON BOOKING
FOR EACH ROW
BEGIN
    INSERT INTO AUDIT_LOG (TableName, ActionType, RecordID, ChangeDescription)
    VALUES ('BOOKING', 'INSERT', NEW.BookingID, CONCAT('New booking created for Customer ', NEW.CustomerID, ' on Vehicle ', NEW.VehicleID));
END; //

DELIMITER ;

INSERT INTO CUSTOMER (CustomerID, Name, Phone, Email, License_No) VALUES
('C001', 'Alice Smith', '555-0101', 'alice@email.com', 'DL1001'),
('C002', 'Bob Jones', '555-0102', 'bob@email.com', 'DL1002'),
('C003', 'Charlie Day', '555-0103', 'charlie@email.com', 'DL1003'),
('C004', 'Diana Prince', '555-0104', 'diana@email.com', 'DL1004'),
('C005', 'Evan Wright', '555-0105', 'evan@email.com', 'DL1005'),
('C006', 'Fiona Gallagher', '555-0106', 'fiona@email.com', 'DL1006'),
('C007', 'George Miller', '555-0107', 'george@email.com', 'DL1007'),
('C008', 'Hannah Abbott', '555-0108', 'hannah@email.com', 'DL1008'),
('C009', 'Ian Malcolm', '555-0109', 'ian@email.com', 'DL1009'),
('C010', 'Julia Roberts', '555-0110', 'julia@email.com', 'DL1010'),
('C011', 'Kevin Hart', '555-0111', 'kevin@email.com', 'DL1011'),
('C012', 'Lily Evans', '555-0112', 'lily@email.com', 'DL1012'),
('C013', 'Mason Mount', '555-0113', 'mason@email.com', 'DL1013'),
('C014', 'Nora Allen', '555-0114', 'nora@email.com', 'DL1014'),
('C015', 'Oscar Isaac', '555-0115', 'oscar@email.com', 'DL1015'),
('C016', 'Penelope Cruz', '555-0116', 'penelope@email.com', 'DL1016'),
('C017', 'Quinn Fabray', '555-0117', 'quinn@email.com', 'DL1017'),
('C018', 'Riley Reid', '555-0118', 'riley@email.com', 'DL1018'),
('C019', 'Sam Wilson', '555-0119', 'sam@email.com', 'DL1019'),
('C020', 'Tara Maclay', '555-0120', 'tara@email.com', 'DL1020'),
('C021', 'Uma Thurman', '555-0121', 'uma@email.com', 'DL1021'),
('C022', 'Victor Stone', '555-0122', 'victor@email.com', 'DL1022'),
('C023', 'Wendy Darling', '555-0123', 'wendy@email.com', 'DL1023'),
('C024', 'Xavier Charles', '555-0124', 'xavier@email.com', 'DL1024'),
('C025', 'Yara Shahidi', '555-0125', 'yara@email.com', 'DL1025');

INSERT INTO BRANCH (BranchID, Location, Contact_No) VALUES
('B01', 'Downtown Main', '800-111-0001'),
('B02', 'International Airport', '800-111-0002'),
('B03', 'Suburban North', '800-111-0003'),
('B04', 'City Center West', '800-111-0004'),
('B05', 'Eastside Mall', '800-111-0005'),
('B06', 'Central Station', '800-111-0006'),
('B07', 'Harbor Point', '800-111-0007'),
('B08', 'Silicon Valley', '800-111-0008'),
('B09', 'Mountain Ridge', '800-111-0009'),
('B10', 'Ocean Bay', '800-111-0010'),
('B11', 'Industrial Park', '800-111-0011'),
('B12', 'University Campus', '800-111-0012'),
('B13', 'Grand Station', '800-111-0013'),
('B14', 'Tech Park North', '800-111-0014'),
('B15', 'Financial District', '800-111-0015'),
('B16', 'Southlake', '800-111-0016'),
('B17', 'Westwood', '800-111-0017'),
('B18', 'Pine Hills', '800-111-0018'),
('B19', 'Riverwalk', '800-111-0019'),
('B20', 'Highland Center', '800-111-0020'),
('B21', 'Cedar Grove', '800-111-0021'),
('B22', 'Maple Leaf', '800-111-0022'),
('B23', 'Oak Square', '800-111-0023'),
('B24', 'Cherry Hill', '800-111-0024'),
('B25', 'Sunset Boulevard', '800-111-0025');

INSERT INTO VEHICLE (VehicleID, Make, Model, Year, Daily_Rate, Status, BranchID) VALUES
('V101', 'Toyota', 'Camry', 2022, 55.00, 'Available', 'B01'),
('V102', 'Ford', 'Mustang', 2023, 95.00, 'Rented', 'B02'),
('V103', 'Honda', 'Civic', 2021, 45.00, 'Available', 'B03'),
('V104', 'Chevrolet', 'Malibu', 2020, 50.00, 'Rented', 'B04'),
('V105', 'Tesla', 'Model 3', 2023, 110.00, 'Available', 'B05'),
('V106', 'Nissan', 'Altima', 2022, 50.00, 'Maintenance', 'B06'),
('V107', 'Hyundai', 'Elantra', 2021, 40.00, 'Available', 'B07'),
('V108', 'Jeep', 'Wrangler', 2022, 85.00, 'Rented', 'B08'),
('V109', 'BMW', '3 Series', 2023, 120.00, 'Available', 'B09'),
('V110', 'Audi', 'A4', 2022, 115.00, 'Available', 'B10'),
('V111', 'Mercedes', 'C-Class', 2023, 125.00, 'Rented', 'B11'),
('V112', 'Volkswagen', 'Jetta', 2021, 45.00, 'Available', 'B12'),
('V113', 'Subaru', 'Outback', 2022, 75.00, 'Available', 'B13'),
('V114', 'Mazda', 'Mazda3', 2022, 50.00, 'Rented', 'B14'),
('V115', 'Kia', 'Optima', 2021, 45.00, 'Maintenance', 'B15'),
('V116', 'Lexus', 'IS', 2023, 105.00, 'Available', 'B16'),
('V117', 'Volvo', 'S60', 2022, 95.00, 'Rented', 'B17'),
('V118', 'Porsche', '911', 2023, 250.00, 'Available', 'B18'),
('V119', 'Dodge', 'Charger', 2021, 80.00, 'Rented', 'B19'),
('V120', 'Chrysler', '300', 2020, 60.00, 'Available', 'B20'),
('V121', 'GMC', 'Terrain', 2022, 70.00, 'Available', 'B21'),
('V122', 'Buick', 'Encore', 2021, 55.00, 'Rented', 'B22'),
('V123', 'Cadillac', 'CTS', 2022, 110.00, 'Available', 'B23'),
('V124', 'Acura', 'TLX', 2023, 90.00, 'Maintenance', 'B24'),
('V125', 'Infiniti', 'Q50', 2022, 85.00, 'Available', 'B25');

INSERT INTO BOOKING (BookingID, CustomerID, VehicleID, Start_Date, End_Date, Total_Amount) VALUES
('BK001', 'C001', 'V101', '2023-11-01', '2023-11-03', 110.00),
('BK002', 'C002', 'V102', '2023-11-02', '2023-11-04', 190.00),
('BK003', 'C003', 'V103', '2023-11-05', '2023-11-08', 135.00),
('BK004', 'C004', 'V104', '2023-11-06', '2023-11-07', 50.00),
('BK005', 'C005', 'V105', '2023-11-10', '2023-11-12', 220.00),
('BK006', 'C006', 'V107', '2023-11-11', '2023-11-15', 160.00),
('BK007', 'C007', 'V108', '2023-11-12', '2023-11-14', 170.00),
('BK008', 'C008', 'V109', '2023-11-15', '2023-11-18', 360.00),
('BK009', 'C009', 'V110', '2023-11-16', '2023-11-17', 115.00),
('BK010', 'C010', 'V111', '2023-11-20', '2023-11-25', 625.00),
('BK011', 'C011', 'V112', '2023-11-21', '2023-11-23', 90.00),
('BK012', 'C012', 'V113', '2023-11-22', '2023-11-26', 300.00),
('BK013', 'C013', 'V114', '2023-12-01', '2023-12-05', 200.00),
('BK014', 'C014', 'V116', '2023-12-02', '2023-12-04', 210.00),
('BK015', 'C015', 'V117', '2023-12-05', '2023-12-06', 95.00),
('BK016', 'C016', 'V118', '2023-12-10', '2023-12-12', 500.00),
('BK017', 'C017', 'V119', '2023-12-11', '2023-12-15', 320.00),
('BK018', 'C018', 'V120', '2023-12-12', '2023-12-14', 120.00),
('BK019', 'C019', 'V121', '2023-12-15', '2023-12-18', 210.00),
('BK020', 'C020', 'V122', '2023-12-16', '2023-12-20', 220.00),
('BK021', 'C021', 'V123', '2023-12-20', '2023-12-22', 220.00),
('BK022', 'C022', 'V125', '2023-12-21', '2023-12-25', 340.00),
('BK023', 'C023', 'V101', '2023-12-26', '2023-12-28', 110.00),
('BK024', 'C024', 'V102', '2023-12-27', '2023-12-30', 285.00),
('BK025', 'C025', 'V105', '2023-12-28', '2023-12-31', 330.00);

INSERT INTO PAYMENT (PaymentID, BookingID, Amount, Payment_Date, Method) VALUES
('P001', 'BK001', 110.00, '2023-11-01', 'Credit Card'),
('P002', 'BK002', 190.00, '2023-11-02', 'Debit Card'),
('P003', 'BK003', 135.00, '2023-11-05', 'Cash'),
('P004', 'BK004', 50.00, '2023-11-06', 'Credit Card'),
('P005', 'BK005', 220.00, '2023-11-10', 'Bank Transfer'),
('P006', 'BK006', 160.00, '2023-11-11', 'Credit Card'),
('P007', 'BK007', 170.00, '2023-11-12', 'Debit Card'),
('P008', 'BK008', 360.00, '2023-11-15', 'Credit Card'),
('P009', 'BK009', 115.00, '2023-11-16', 'Cash'),
('P010', 'BK010', 625.00, '2023-11-20', 'Bank Transfer'),
('P011', 'BK011', 90.00, '2023-11-21', 'Credit Card'),
('P012', 'BK012', 300.00, '2023-11-22', 'Debit Card'),
('P013', 'BK013', 200.00, '2023-12-01', 'Credit Card'),
('P014', 'BK014', 210.00, '2023-12-02', 'Credit Card'),
('P015', 'BK015', 95.00, '2023-12-05', 'Cash'),
('P016', 'BK016', 500.00, '2023-12-10', 'Credit Card'),
('P017', 'BK017', 320.00, '2023-12-11', 'Bank Transfer'),
('P018', 'BK018', 120.00, '2023-12-12', 'Debit Card'),
('P019', 'BK019', 210.00, '2023-12-15', 'Credit Card'),
('P020', 'BK020', 220.00, '2023-12-16', 'Cash'),
('P021', 'BK021', 220.00, '2023-12-20', 'Credit Card'),
('P022', 'BK022', 340.00, '2023-12-21', 'Debit Card'),
('P023', 'BK023', 110.00, '2023-12-26', 'Credit Card'),
('P024', 'BK024', 285.00, '2023-12-27', 'Bank Transfer'),
('P025', 'BK025', 330.00, '2023-12-28', 'Credit Card');

SELECT C.Name, B.Start_Date, B.End_Date FROM CUSTOMER C JOIN BOOKING B ON C.CustomerID = B.CustomerID;
SELECT V.Make, V.Model, B.Start_Date FROM VEHICLE V JOIN BOOKING B ON V.VehicleID = B.VehicleID;
SELECT BR.Location, COUNT(V.VehicleID) AS Num_Vehicles FROM BRANCH BR JOIN VEHICLE V ON BR.BranchID = V.BranchID GROUP BY BR.Location;
SELECT P.Method, SUM(P.Amount) AS Total_Paid FROM PAYMENT P GROUP BY P.Method;
SELECT C.Name, P.Amount, P.Method FROM CUSTOMER C JOIN BOOKING B ON C.CustomerID = B.CustomerID JOIN PAYMENT P ON B.BookingID = P.BookingID;
SELECT COUNT(*) AS Total_Vehicles FROM VEHICLE;
SELECT AVG(Daily_Rate) AS Avg_Rate FROM VEHICLE;
SELECT SUM(Amount) AS Total_Revenue FROM PAYMENT;
SELECT MAX(Daily_Rate) AS Max_Rate FROM VEHICLE;
SELECT Status, COUNT(*) AS Vehicle_Count FROM VEHICLE GROUP BY Status;
SELECT Name FROM CUSTOMER WHERE CustomerID IN (SELECT CustomerID FROM BOOKING);
SELECT Make, Model, Daily_Rate FROM VEHICLE WHERE Daily_Rate > (SELECT AVG(Daily_Rate) FROM VEHICLE);
SELECT BranchID, COUNT(*) AS Vehicle_Count FROM VEHICLE GROUP BY BranchID HAVING Vehicle_Count = (SELECT MAX(v_count) FROM (SELECT COUNT(*) v_count FROM VEHICLE GROUP BY BranchID) v_sub);
SELECT Method, Amount FROM PAYMENT WHERE Amount > (SELECT AVG(Amount) FROM PAYMENT);
SELECT * FROM BOOKING WHERE VehicleID IN (SELECT VehicleID FROM VEHICLE WHERE BranchID = 'B01');

CREATE VIEW Available_Vehicles AS SELECT V.VehicleID, V.Make, V.Model, V.Daily_Rate, BR.Location FROM VEHICLE V JOIN BRANCH BR ON V.BranchID = BR.BranchID WHERE Status = 'Available';
CREATE VIEW Customer_History AS SELECT C.Name, V.Make, V.Model, B.Start_Date, B.End_Date, P.Amount, P.Payment_Date FROM CUSTOMER C JOIN BOOKING B ON C.CustomerID = B.CustomerID JOIN VEHICLE V ON B.VehicleID = V.VehicleID JOIN PAYMENT P ON B.BookingID = P.BookingID;

UPDATE VEHICLE SET Status = 'Available' WHERE VehicleID = 'V104';
UPDATE VEHICLE SET Status = 'Maintenance' WHERE VehicleID = 'V103';
INSERT INTO BOOKING (BookingID, CustomerID, VehicleID, Start_Date, End_Date, Total_Amount) VALUES ('BK026', 'C006', 'V101', '2024-01-10', '2024-01-15', 275.00);
UPDATE VEHICLE SET Status = 'Rented' WHERE VehicleID = 'V101';

SELECT * FROM AUDIT_LOG ORDER BY ChangeDate DESC;