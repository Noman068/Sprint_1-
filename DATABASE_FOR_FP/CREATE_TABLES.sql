

use  [care_6612];
go

IF OBJECT_ID('DBO.ROLES','U') IS NULL
CREATE TABLE DBO.ROLES (
ID INT IDENTITY(1,1) PRIMARY KEY,
ROLENAME VARCHAR(50) NOT NULL

);
GO



IF OBJECT_ID('DBO.USERS','U') IS NULL
CREATE TABLE DBO.USERS (
	ID INT IDENTITY(1,1) PRIMARY KEY,
	FIRSTNAME VARCHAR(25) NOT NULL ,
	LASTNAME VARCHAR(25) NOT NULL ,
	USER_PASSWORD_HASHED VARBINARY(255) NOT NULL,
	USERADDRESS VARCHAR(255) NOT NULL,
	EMAIL VARCHAR(100) unique NOT NULL,
	PHONE_NO VARCHAR(25) NOT NULL,
	ROLEID INT NOT NULL,
	CONSTRAINT FK_USER_ROLE FOREIGN KEY (ROLEID) REFERENCES DBO.ROLES(ID)
);
GO



IF OBJECT_ID('DBO.AUDITLOG','U') IS NULL
CREATE TABLE DBO.AUDITLOG(
ID INT IDENTITY(1,1) PRIMARY KEY,
_ACTION VARCHAR(25) NOT NULL,
_STATUS BIT NOT NULL DEFAULT 0,
_TIME DATETIME ,
DETAILS VARCHAR(200),
USERID INT NOT NULL,
CONSTRAINT FK_AUDIT_USER FOREIGN KEY (USERID) REFERENCES  DBO.USERS(ID)
);
GO

IF OBJECT_ID('DBO.PATIENTS','U') IS NULL
CREATE TABLE DBO.PATIENTS(
ID INT IDENTITY(1,1) PRIMARY KEY,
FIRSTNAME VARCHAR(25) NOT NULL,
LASTNAME VARCHAR(25) NOT NULL,
GENDER VARCHAR(10) NOT NULL,
USERADDRESS VARCHAR(255) NOT NULL,
EMAIL VARCHAR(100) UNIQUE NOT NULL,
PHONENO VARCHAR(25) NOT NULL,
EMERGENCY_PHONE VARCHAR(20) NOT NULL
);
GO





--INSERT INTO DBO.PATIENTS (FIRSTNAME, LASTNAME, GENDER, USERADDRESS, EMAIL, PHONENO, EMERGENCY_PHONE)
--VALUES
--('John', 'Doe', 'Male', '123 Main St, New York', 'john.doe1@example.com', '555-1001', '555-9001'),
--('Jane', 'Smith', 'Female', '456 Oak Ave, Los Angeles', 'jane.smith2@example.com', '555-1002', '555-9002'),
--('Michael', 'Johnson', 'Male', '789 Pine Rd, Chicago', 'michael.johnson3@example.com', '555-1003', '555-9003'),
--('Emily', 'Davis', 'Female', '321 Maple Dr, Houston', 'emily.davis4@example.com', '555-1004', '555-9004'),
--('David', 'Miller', 'Male', '654 Cedar St, Phoenix', 'david.miller5@example.com', '555-1005', '555-9005'),
--('Sophia', 'Wilson', 'Female', '987 Birch Ln, Philadelphia', 'sophia.wilson6@example.com', '555-1006', '555-9006'),
--('James', 'Anderson', 'Male', '147 Spruce Ct, San Antonio', 'james.anderson7@example.com', '555-1007', '555-9007'),
--('Olivia', 'Thomas', 'Female', '258 Walnut Rd, Dallas', 'olivia.thomas8@example.com', '555-1008', '555-9008'),
--('Daniel', 'Taylor', 'Male', '369 Chestnut Blvd, San Diego', 'daniel.taylor9@example.com', '555-1009', '555-9009'),
--('Ava', 'Moore', 'Female', '159 Ash St, San Jose', 'ava.moore10@example.com', '555-1010', '555-9010'),
--('Ethan', 'Jackson', 'Male', '753 Poplar Way, Austin', 'ethan.jackson11@example.com', '555-1011', '555-9011'),
--('Isabella', 'White', 'Female', '852 Palm Ave, Jacksonville', 'isabella.white12@example.com', '555-1012', '555-9012'),
--('Matthew', 'Harris', 'Male', '951 Cypress Dr, Fort Worth', 'matthew.harris13@example.com', '555-1013', '555-9013'),
--('Mia', 'Martin', 'Female', '159 Redwood St, Columbus', 'mia.martin14@example.com', '555-1014', '555-9014'),
--('Alexander', 'Thompson', 'Male', '753 Magnolia Ct, Charlotte', 'alexander.thompson15@example.com', '555-1015', '555-9015'),
--('Amelia', 'Garcia', 'Female', '852 Willow Ln, San Francisco', 'amelia.garcia16@example.com', '555-1016', '555-9016'),
--('Benjamin', 'Martinez', 'Male', '951 Fir St, Indianapolis', 'benjamin.martinez17@example.com', '555-1017', '555-9017'),
--('Charlotte', 'Robinson', 'Female', '147 Hickory Rd, Seattle', 'charlotte.robinson18@example.com', '555-1018', '555-9018'),
--('Henry', 'Clark', 'Male', '258 Dogwood Dr, Denver', 'henry.clark19@example.com', '555-1019', '555-9019'),
--('Harper', 'Rodriguez', 'Female', '369 Alder Blvd, Washington', 'harper.rodriguez20@example.com', '555-1020', '555-9020'),
--('Logan', 'Lewis', 'Male', '159 Birch Ct, Boston', 'logan.lewis21@example.com', '555-1021', '555-9021'),
--('Ella', 'Lee', 'Female', '753 Elm St, Nashville', 'ella.lee22@example.com', '555-1022', '555-9022'),
--('Jackson', 'Walker', 'Male', '852 Spruce Ln, Detroit', 'jackson.walker23@example.com', '555-1023', '555-9023'),
--('Abigail', 'Hall', 'Female', '951 Oak Ct, Memphis', 'abigail.hall24@example.com', '555-1024', '555-9024'),
--('Sebastian', 'Allen', 'Male', '147 Cedar Ave, Portland', 'sebastian.allen25@example.com', '555-1025', '555-9025'),
--('Evelyn', 'Young', 'Female', '258 Maple Blvd, Oklahoma City', 'evelyn.young26@example.com', '555-1026', '555-9026'),
--('Jack', 'King', 'Male', '369 Pine Dr, Las Vegas', 'jack.king27@example.com', '555-1027', '555-9027'),
--('Scarlett', 'Wright', 'Female', '159 Redwood Ct, Louisville', 'scarlett.wright28@example.com', '555-1028', '555-9028'),
--('Lucas', 'Scott', 'Male', '753 Palm Way, Baltimore', 'lucas.scott29@example.com', '555-1029', '555-9029'),
--('Grace', 'Torres', 'Female', '852 Cypress Ln, Milwaukee', 'grace.torres30@example.com', '555-1030', '555-9030'),
--('William', 'Nguyen', 'Male', '951 Poplar St, Albuquerque', 'william.nguyen31@example.com', '555-1031', '555-9031'),
--('Chloe', 'Hill', 'Female', '147 Walnut Dr, Tucson', 'chloe.hill32@example.com', '555-1032', '555-9032'),
--('Joseph', 'Green', 'Male', '258 Ash Ct, Fresno', 'joseph.green33@example.com', '555-1033', '555-9033'),
--('Victoria', 'Adams', 'Female', '369 Magnolia Ln, Sacramento', 'victoria.adams34@example.com', '555-1034', '555-9034'),
--('Samuel', 'Baker', 'Male', '159 Hickory Rd, Kansas City', 'samuel.baker35@example.com', '555-1035', '555-9035'),
--('Hannah', 'Nelson', 'Female', '753 Fir Dr, Atlanta', 'hannah.nelson36@example.com', '555-1036', '555-9036'),
--('Owen', 'Carter', 'Male', '852 Willow Ave, Miami', 'owen.carter37@example.com', '555-1037', '555-9037'),
--('Lily', 'Mitchell', 'Female', '951 Dogwood Ln, Raleigh', 'lily.mitchell38@example.com', '555-1038', '555-9038'),
--('Anthony', 'Perez', 'Male', '147 Alder Ct, Omaha', 'anthony.perez39@example.com', '555-1039', '555-9039'),
--('Zoe', 'Roberts', 'Female', '258 Elm Dr, Colorado Springs', 'zoe.roberts40@example.com', '555-1040', '555-9040'),
--('Andrew', 'Turner', 'Male', '369 Palm St, Minneapolis', 'andrew.turner41@example.com', '555-1041', '555-9041'),
--('Aria', 'Phillips', 'Female', '159 Cypress Ln, Arlington', 'aria.phillips42@example.com', '555-1042', '555-9042'),
--('Joshua', 'Campbell', 'Male', '753 Redwood Dr, Tampa', 'joshua.campbell43@example.com', '555-1043', '555-9043'),
--('Sofia', 'Parker', 'Female', '852 Birch Ct, New Orleans', 'sofia.parker44@example.com', '555-1044', '555-9044'),
--('Christopher', 'Evans', 'Male', '951 Spruce Blvd, Cleveland', 'christopher.evans45@example.com', '555-1045', '555-9045'),
--('Ella', 'Edwards', 'Female', '147 Walnut Ln, Anaheim', 'ella.edwards46@example.com', '555-1046', '555-9046'),
--('Ryan', 'Collins', 'Male', '258 Maple Ct, Aurora', 'ryan.collins47@example.com', '555-1047', '555-9047'),
--('Avery', 'Stewart', 'Female', '369 Oak Dr, Honolulu', 'avery.stewart48@example.com', '555-1048', '555-9048'),
--('Dylan', 'Morris', 'Male', '159 Pine Ln, Riverside', 'dylan.morris49@example.com', '555-1049', '555-9049'),
--('Layla', 'Murphy', 'Female', '753 Ash Ct, Orlando', 'layla.murphy50@example.com', '555-1050', '555-9050');
--GO
