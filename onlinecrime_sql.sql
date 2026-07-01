CREATE DATABASE OnlineCrime;

USE OnlineCrime;

-- Users Table
CREATE TABLE Users
(
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    Password NVARCHAR(100) NOT NULL,
    Role NVARCHAR(50) NOT NULL
);


INSERT INTO Users (FullName, Email, Password, Role)
VALUES
('Amaani Cabaas','amaani@gmail.com','123456','Admin'),
('Ahmed Ali','ahmed@gmail.com','123456','Officer'),
('Ayan Omar','ayan@gmail.com','123456','User'),
('Mohamed Noor','mohamed@gmail.com','123456','User'),
('Fatima Hassan','fatima@gmail.com','123456','Officer'),
('Abdi Yusuf','abdi@gmail.com','123456','User'),
('Hodan Ali','hodan@gmail.com','123456','User'),
('Mohamud Aden','mohamud@gmail.com','123456','Officer'),
('Khadra Nur','khadra@gmail.com','123456','User'),
('Said Hassan','said@gmail.com','123456','User');

select*from users

-- Crimes Table
CREATE TABLE Crimes
(
    CrimeId INT IDENTITY(1,1) PRIMARY KEY,
    CrimeTitle NVARCHAR(100) NOT NULL,
    CrimeType NVARCHAR(50) NOT NULL,
    Description NVARCHAR(500),
    Location NVARCHAR(100),
    CrimeDate DATE,
    UserId INT,
    FOREIGN KEY (UserId) REFERENCES Users(UserId)
);

INSERT INTO Crimes (CrimeTitle, CrimeType, Description, Location, CrimeDate, UserId)
VALUES
('Jebin Guri','jebin','Guri ayaa la jebiyey','Muqdisho','2026-01-10',1),
('Dhac Gaari','Dhac','Gaari ayaa la dhacay','Muqdisho','2026-01-15',2),
('Dhac telafan','Dhac','telafan ayaa la dhacay','hargeysa','2026-02-01',3),
('Khiyaano Lacageed','Khiyaano','Lacag ayaa lagu dhacay','Muqdisho','2026-02-05',4),
('Weerar Jir Dil','Rabshad','Qof ayaa la garaacay','Boosaaso','2026-02-10',5),
('Jeebsiib','Xatooyo','Boorsada ayaa laga qaatay','Muqdisho','2026-02-15',6),
('Dambi Internet','Cyber Crime','Akoon ayaa la jabsaday','Kismaayo','2026-03-01',7),
('Xatooyo Gaari','Xatooyo','Gaari ayaa la xaday','Baydhabo','2026-03-10',8),
('Dhac Dukaan','Dhac','Dukaan ayaa la dhacay','Muqdisho','2026-03-15',9),
('Been Abuur Dukumenti','Been Abuur','Warqado been abuur ah','Garoowe','2026-03-20',10);

select*from Crimes

-- Suspects Table
CREATE TABLE Suspects
(
    SuspectId INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Gender NVARCHAR(10),
    Phone NVARCHAR(20),
    Address NVARCHAR(200),
    CrimeId INT,
    FOREIGN KEY (CrimeId) REFERENCES Crimes(CrimeId)
);

INSERT INTO Suspects (FullName, Gender, Phone, Address, CrimeId)
VALUES
('Hassan sheikh mohamud','male','0615430000','Muqdisho',1),
('Axmed Nuur ali','male','0612324567','Muqdisho',2),
('Safiyo mohamed ibrahim','female','0619426858','Muqdisho',3),
('Maxamed Cali mohamed','male','0615436754','Boosaaso',4),
('Faadumo Yuusuf ali','female','0612329876','Kismaayo',5),
('Cabdi Nuur ali','male','0616738976','Baydhabo',6),
('Hodan Cali abdi','female','0615786465','Garoowe',7),
('Saciid Cabdi mohamed','male','0611436578','Muqdisho',8),
('maryam yusuf hussen','female','0616644277','Muqdisho',9),
('Yaasiin Cali ahmed','male','0618964242','Hargeysa',10);

select*from Suspects

-- Reports Table
CREATE TABLE Reports
(
    ReportId INT IDENTITY(1,1) PRIMARY KEY,
    ReportDate DATE NOT NULL,
    Status NVARCHAR(50),
    CrimeId INT,
    FOREIGN KEY (CrimeId) REFERENCES Crimes(CrimeId)
);

INSERT INTO Reports(ReportDate, Status, CrimeId)
VALUES
('2026-01-11','La Sugayo',1),
('2026-01-16','Baaritaan Socda',2),
('2026-02-02','La Xaliyey',3),
('2026-02-06','La Sugayo',4),
('2026-02-11','La Xiray',5),
('2026-02-16','Baaritaan Socda',6),
('2026-03-02','La Sugayo',7),
('2026-03-11','La Xaliyey',8),
('2026-03-16','La Xiray',9),
('2026-03-21','La Sugayo',10);


select*from Reports