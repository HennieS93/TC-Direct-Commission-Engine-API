/*CREATE DATABASE*/
CREATE DATABASE TCDirectCommissionEngine;
GO
USE TCDirectCommissionEngine;
GO

/*CREATE TABLE: Levels*/
CREATE TABLE Levels
(
    LevelId INT PRIMARY KEY,
    LevelName NVARCHAR(50) NULL,
    Description NVARCHAR(200) NULL
);
GO


/*INSERT DATA - LEVELS*/
INSERT INTO Levels (LevelId, LevelName, Description)
VALUES
(0, 'Self', 'The selected distributor'),
(1, 'Direct Downline', 'Direct child distributors'),
(2, 'Second-Level Downline', 'Children of direct downline');
GO


/*CREATE TABLE: Distributors*/
CREATE TABLE Distributors
(
    Id INT PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    SponsorId INT NULL,
    JoinDate DATE NOT NULL,

    CONSTRAINT FK_Distributors_Sponsor
        FOREIGN KEY (SponsorId)
        REFERENCES Distributors(Id)

);
GO


/*CREATE TABLE: Sales*/
CREATE TABLE Sales
(
    Id INT PRIMARY KEY,
    DistributorId INT NOT NULL,
    Amount DECIMAL(18,2) NOT NULL,
    SaleDate DATE NOT NULL,

    CONSTRAINT FK_Sales_Distributor
        FOREIGN KEY (DistributorId)
        REFERENCES Distributors(Id)
);
GO




/*INSERT DATA - DISTRIBUTORS*/
INSERT INTO Distributors (Id, Name, SponsorId, JoinDate)
VALUES
/*Level 0*/
(1, 'User 1', NULL, '2024-01-01'),

/*Level 1*/
(2, 'User 2', 1, '2024-01-05'),
(3, 'User 3', 1, '2024-01-10'),

/*Level 2*/
(4, 'User 4', 2, '2024-01-15'),
(5, 'User 5', 2, '2024-01-20'),
(6, 'User 6', 3, '2024-01-25'),

/*Level 3*/
(7, 'User 7', 4, '2024-02-01');
GO


/*INSERT DATA - SALES*/
INSERT INTO Sales (Id, DistributorId, Amount, SaleDate)
VALUES
/*User 1*/
(1, 1, 1000.00, '2026-05-01'),
(2, 1, 1500.00, '2026-05-03'),

/*User 2*/
(3, 2, 2000.00, '2026-05-02'),
(4, 2, 500.00,  '2026-05-10'),

/*User 3*/
(5, 3, 3000.00, '2026-05-04'),

/*User 4*/
(6, 4, 1200.00, '2026-05-05'),

/*User 5*/
(7, 5, 800.00, '2026-05-06'),
(8, 5, 400.00, '2026-05-12'),

/*User 6*/
(9, 6, 2200.00, '2026-05-07'),

/*User 3*/
(10, 7, 9999.00, '2026-05-08');
GO

/*   ADDITIONAL SALES WITH DIFFERENT DATES FOR EXISTING USERS*/
INSERT INTO Sales (Id, DistributorId, Amount, SaleDate)
VALUES

/* JANUARY 2026*/
(11, 1, 1800.00, '2026-01-05'),
(12, 2, 1500.00, '2026-01-10'),
(13, 3, 2200.00, '2026-01-15'),
(14, 5, 950.00,  '2026-01-22'),

/*FEBRUARY 2026*/
(15, 1, 900.00,  '2026-02-03'),
(16, 4, 1200.00, '2026-02-11'),
(17, 6, 4100.00, '2026-02-18'),
(18, 2, 600.00,  '2026-02-25'),

/*MARCH 2026*/
(19, 3, 1750.00, '2026-03-02'),
(20, 5, 1300.00, '2026-03-09'),
(21, 1, 2500.00, '2026-03-14'),
(22, 7, 9999.00, '2026-03-20'),

/*APRIL 2026*/
(23, 4, 2200.00, '2026-04-04'),
(24, 2, 2800.00, '2026-04-12'),
(25, 6, 1500.00, '2026-04-19'),
(26, 5, 750.00,  '2026-04-28'),

/*MAY 2026*/
(27, 3, 3400.00, '2026-05-05'),
(28, 1, 1100.00, '2026-05-11'),
(29, 4, 2600.00, '2026-05-18'),
(30, 6, 3200.00, '2026-05-26'),

/*JUNE 2026*/
(31, 2, 700.00,  '2026-06-03'),
(32, 5, 1450.00, '2026-06-09'),
(33, 3, 2100.00, '2026-06-16'),
(34, 7, 4500.00, '2026-06-24'),

/*JULY 2026*/
(35, 1, 3100.00, '2026-07-02'),
(36, 4, 900.00,  '2026-07-08'),
(37, 2, 1250.00, '2026-07-15'),
(38, 6, 2800.00, '2026-07-22'),

/*AUGUST 2026*/
(39, 5, 1700.00, '2026-08-01'),
(40, 3, 800.00,  '2026-08-07'),
(41, 1, 4200.00, '2026-08-14'),
(42, 4, 1350.00, '2026-08-21');



/*VERIFY DATA*/
SELECT * FROM Distributors;
SELECT * FROM Sales;
GO