CREATE DATABASE Banking_Management_System;

USE Banking_Management_System;
CREATE TABLE Branch(
Branch_ID INT PRIMARY KEY AUTO_INCREMENT,
Branch_Name VARCHAR(100) NOT NULL,
IFSC_Code VARCHAR(20) UNIQUE NOT NULL,
City VARCHAR(50),
State VARCHAR(50),
Phone VARCHAR(15)
);
CREATE TABLE Customer(
Customer_ID INT PRIMARY KEY AUTO_INCREMENT,
First_Name VARCHAR(50),
Last_Name VARCHAR(50),
DOB DATE,
Gender ENUM('Male','Female','Other'),
Phone VARCHAR(15) UNIQUE,
Email VARCHAR(100) UNIQUE,
Address VARCHAR(200),
Aadhar_No VARCHAR(12) UNIQUE,
PAN_No VARCHAR(10) UNIQUE,
Branch_ID INT,
FOREIGN KEY(Branch_ID)
REFERENCES Branch(Branch_ID)
);
CREATE TABLE Employee(
Employee_ID INT PRIMARY KEY AUTO_INCREMENT,
Emp_Name VARCHAR(100),
Designation VARCHAR(50),
Salary DECIMAL(10,2),
Phone VARCHAR(15),
Email VARCHAR(100),
Branch_ID INT,
Joining_Date DATE,
FOREIGN KEY(Branch_ID)
REFERENCES Branch(Branch_ID)
);
CREATE TABLE Account(
Account_No BIGINT PRIMARY KEY,
Customer_ID INT,
Branch_ID INT,
Account_Type ENUM('Savings','Current'),
Balance DECIMAL(15,2) DEFAULT 0,
Open_Date DATE,
Status ENUM('Active','Inactive') DEFAULT 'Active',
FOREIGN KEY(Customer_ID)
REFERENCES Customer(Customer_ID),
FOREIGN KEY(Branch_ID)
REFERENCES Branch(Branch_ID)
);
CREATE TABLE Bank_Transaction(
Transaction_ID INT PRIMARY KEY AUTO_INCREMENT,
Account_No BIGINT,
Transaction_Type ENUM('Deposit','Withdraw','Transfer'),
Amount DECIMAL(12,2),
Transaction_Date DATETIME,
Description VARCHAR(200),
FOREIGN KEY(Account_No)
REFERENCES Account(Account_No)
);
CREATE TABLE Loan(
Loan_ID INT PRIMARY KEY AUTO_INCREMENT,
Customer_ID INT,
Loan_Type VARCHAR(50),
Loan_Amount DECIMAL(12,2),
Interest_Rate DECIMAL(5,2),
Loan_Date DATE,
Status VARCHAR(20),
FOREIGN KEY(Customer_ID)
REFERENCES Customer(Customer_ID)
);
CREATE TABLE Card(
Card_ID INT PRIMARY KEY AUTO_INCREMENT,
Account_No BIGINT,
Card_Number VARCHAR(16) UNIQUE,
Card_Type ENUM('Debit','Credit'),
Expiry_Date DATE,
CVV CHAR(3),
FOREIGN KEY(Account_No)
REFERENCES Account(Account_No)
);
CREATE TABLE ATM(
ATM_ID INT PRIMARY KEY AUTO_INCREMENT,
Location VARCHAR(100),
Branch_ID INT,
Cash_Available DECIMAL(15,2),
FOREIGN KEY(Branch_ID)
REFERENCES Branch(Branch_ID)
);
CREATE TABLE ATM_Transaction(
ATM_Transaction_ID INT PRIMARY KEY AUTO_INCREMENT,
ATM_ID INT,
Account_No BIGINT,
Amount DECIMAL(12,2),
Transaction_Date DATETIME,
FOREIGN KEY(ATM_ID)
REFERENCES ATM(ATM_ID),
FOREIGN KEY(Account_No)
REFERENCES Account(Account_No)
);
CREATE TABLE Beneficiary(
Beneficiary_ID INT PRIMARY KEY AUTO_INCREMENT,
Customer_ID INT,
Beneficiary_Name VARCHAR(100),
Beneficiary_Account BIGINT,
IFSC VARCHAR(20),
FOREIGN KEY(Customer_ID)
REFERENCES Customer(Customer_ID)
);
CREATE TABLE Fund_Transfer(
Transfer_ID INT PRIMARY KEY AUTO_INCREMENT,
From_Account BIGINT,
To_Account BIGINT,
Amount DECIMAL(12,2),
Transfer_Date DATETIME,
Status VARCHAR(20),
FOREIGN KEY(From_Account)
REFERENCES Account(Account_No),
FOREIGN KEY(To_Account)
REFERENCES Account(Account_No)
);
CREATE TABLE Cheque_Book(
ChequeBook_ID INT PRIMARY KEY AUTO_INCREMENT,
Account_No BIGINT,
Issue_Date DATE,
Leaves_Issued INT,
Status VARCHAR(20),
FOREIGN KEY(Account_No)
REFERENCES Account(Account_No)
);
CREATE TABLE Fixed_Deposit(
FD_ID INT PRIMARY KEY AUTO_INCREMENT,
Customer_ID INT,
Amount DECIMAL(12,2),
Interest DECIMAL(5,2),
Start_Date DATE,
Maturity_Date DATE,
FOREIGN KEY(Customer_ID)
REFERENCES Customer(Customer_ID)
);
CREATE TABLE Locker(
Locker_ID INT PRIMARY KEY AUTO_INCREMENT,
Customer_ID INT,
Locker_Number VARCHAR(20),
Rent DECIMAL(8,2),
Status VARCHAR(20),
FOREIGN KEY(Customer_ID)
REFERENCES Customer(Customer_ID)
);
CREATE TABLE Login(
Login_ID INT PRIMARY KEY AUTO_INCREMENT,
Customer_ID INT,
Username VARCHAR(50) UNIQUE,
Password VARCHAR(100),
Last_Login DATETIME,
FOREIGN KEY(Customer_ID)
REFERENCES Customer(Customer_ID)
);
CREATE TABLE Payment(
Payment_ID INT PRIMARY KEY AUTO_INCREMENT,
Account_No BIGINT,
Bill_Type VARCHAR(50),
Amount DECIMAL(10,2),
Payment_Date DATE,
FOREIGN KEY(Account_No)
REFERENCES Account(Account_No)
);
CREATE TABLE Audit_Log(
Log_ID INT PRIMARY KEY AUTO_INCREMENT,
Table_Name VARCHAR(50),
Operation_Type VARCHAR(20),
Operation_Date DATETIME,
User_Name VARCHAR(100)
);
CREATE TABLE Nominee(
Nominee_ID INT PRIMARY KEY AUTO_INCREMENT,
Customer_ID INT,
Nominee_Name VARCHAR(100),
Relationship VARCHAR(50),
Phone VARCHAR(15),
FOREIGN KEY(Customer_ID)
REFERENCES Customer(Customer_ID)
);
INSERT INTO Branch (Branch_Name, IFSC_Code, City, State, Phone) VALUES
('Chennai Main','SBIN0001001','Chennai','Tamil Nadu','9876500001'),
('Coimbatore','SBIN0001002','Coimbatore','Tamil Nadu','9876500002'),
('Madurai','SBIN0001003','Madurai','Tamil Nadu','9876500003'),
('Trichy','SBIN0001004','Trichy','Tamil Nadu','9876500004'),
('Salem','SBIN0001005','Salem','Tamil Nadu','9876500005'),
('Erode','SBIN0001006','Erode','Tamil Nadu','9876500006'),
('Vellore','SBIN0001007','Vellore','Tamil Nadu','9876500007'),
('Tirunelveli','SBIN0001008','Tirunelveli','Tamil Nadu','9876500008'),
('Thoothukudi','SBIN0001009','Thoothukudi','Tamil Nadu','9876500009'),
('Kanchipuram','SBIN0001010','Kanchipuram','Tamil Nadu','9876500010'),
('Karur','SBIN0001011','Karur','Tamil Nadu','9876500011'),
('Namakkal','SBIN0001012','Namakkal','Tamil Nadu','9876500012'),
('Dharmapuri','SBIN0001013','Dharmapuri','Tamil Nadu','9876500013'),
('Cuddalore','SBIN0001014','Cuddalore','Tamil Nadu','9876500014'),
('Nagapattinam','SBIN0001015','Nagapattinam','Tamil Nadu','9876500015'),
('Thanjavur','SBIN0001016','Thanjavur','Tamil Nadu','9876500016'),
('Dindigul','SBIN0001017','Dindigul','Tamil Nadu','9876500017'),
('Sivagangai','SBIN0001018','Sivagangai','Tamil Nadu','9876500018'),
('Virudhunagar','SBIN0001019','Virudhunagar','Tamil Nadu','9876500019'),
('Hosur','SBIN0001020','Hosur','Tamil Nadu','9876500020');
INSERT INTO Customer
(First_Name,Last_Name,DOB,Gender,Phone,Email,Address,Aadhar_No,PAN_No,Branch_ID)
VALUES
('Arun','Kumar','1995-01-10','Male','9000000001','arun@gmail.com','Chennai','123456789001','ABCDE1001A',1),
('Priya','R','1994-02-11','Female','9000000002','priya@gmail.com','Coimbatore','123456789002','ABCDE1002A',2),
('Rahul','S','1996-03-12','Male','9000000003','rahul@gmail.com','Madurai','123456789003','ABCDE1003A',3),
('Meena','P','1993-04-15','Female','9000000004','meena@gmail.com','Salem','123456789004','ABCDE1004A',4),
('Vijay','K','1992-05-16','Male','9000000005','vijay@gmail.com','Trichy','123456789005','ABCDE1005A',5),
('Anitha','L','1990-06-17','Female','9000000006','anitha@gmail.com','Erode','123456789006','ABCDE1006A',6),
('Suresh','M','1997-07-18','Male','9000000007','suresh@gmail.com','Vellore','123456789007','ABCDE1007A',7),
('Divya','T','1998-08-19','Female','9000000008','divya@gmail.com','Karur','123456789008','ABCDE1008A',8),
('Karthik','N','1991-09-20','Male','9000000009','karthik@gmail.com','Hosur','123456789009','ABCDE1009A',9),
('Nisha','V','1995-10-21','Female','9000000010','nisha@gmail.com','Thanjavur','123456789010','ABCDE1010A',10),
('Ajay','K','1992-01-22','Male','9000000011','ajay@gmail.com','Chennai','123456789011','ABCDE1011A',11),
('Rani','M','1993-02-23','Female','9000000012','rani@gmail.com','Madurai','123456789012','ABCDE1012A',12),
('Hari','S','1994-03-24','Male','9000000013','hari@gmail.com','Salem','123456789013','ABCDE1013A',13),
('Keerthi','R','1995-04-25','Female','9000000014','keerthi@gmail.com','Erode','123456789014','ABCDE1014A',14),
('Manoj','P','1996-05-26','Male','9000000015','manoj@gmail.com','Namakkal','123456789015','ABCDE1015A',15),
('Pooja','D','1997-06-27','Female','9000000016','pooja@gmail.com','Cuddalore','123456789016','ABCDE1016A',16),
('Ramesh','G','1998-07-28','Male','9000000017','ramesh@gmail.com','Dindigul','123456789017','ABCDE1017A',17),
('Lakshmi','J','1999-08-29','Female','9000000018','lakshmi@gmail.com','Sivagangai','123456789018','ABCDE1018A',18),
('Ganesh','B','1990-09-30','Male','9000000019','ganesh@gmail.com','Virudhunagar','123456789019','ABCDE1019A',19),
('Deepa','C','1991-10-31','Female','9000000020','deepa@gmail.com','Thoothukudi','123456789020','ABCDE1020A',20);
INSERT INTO Employee
(Emp_Name,Designation,Salary,Phone,Email,Branch_ID,Joining_Date)
VALUES
('Rajesh','Manager',75000,'9100000001','rajesh@bank.com',1,'2018-01-01'),
('Kumar','Cashier',40000,'9100000002','kumar@bank.com',2,'2019-02-10'),
('Priyanka','Officer',50000,'9100000003','priyanka@bank.com',3,'2020-03-15'),
('Mohan','Clerk',32000,'9100000004','mohan@bank.com',4,'2021-04-20'),
('Anu','Manager',78000,'9100000005','anu@bank.com',5,'2017-05-25'),
('Ravi','Cashier',42000,'9100000006','ravi@bank.com',6,'2019-06-18'),
('Kiran','Officer',52000,'9100000007','kiran@bank.com',7,'2020-07-22'),
('Vani','Clerk',31000,'9100000008','vani@bank.com',8,'2022-01-12'),
('Sarath','Manager',80000,'9100000009','sarath@bank.com',9,'2016-09-05'),
('John','Officer',51000,'9100000010','john@bank.com',10,'2021-11-11'),
('Employee11','Clerk',30000,'9100000011','e11@bank.com',11,'2020-01-01'),
('Employee12','Cashier',41000,'9100000012','e12@bank.com',12,'2020-02-01'),
('Employee13','Officer',53000,'9100000013','e13@bank.com',13,'2020-03-01'),
('Employee14','Manager',82000,'9100000014','e14@bank.com',14,'2020-04-01'),
('Employee15','Clerk',32000,'9100000015','e15@bank.com',15,'2020-05-01'),
('Employee16','Officer',55000,'9100000016','e16@bank.com',16,'2020-06-01'),
('Employee17','Cashier',43000,'9100000017','e17@bank.com',17,'2020-07-01'),
('Employee18','Manager',85000,'9100000018','e18@bank.com',18,'2020-08-01'),
('Employee19','Officer',56000,'9100000019','e19@bank.com',19,'2020-09-01'),
('Employee20','Clerk',33000,'9100000020','e20@bank.com',20,'2020-10-01');
INSERT INTO Account
(Account_No,Customer_ID,Branch_ID,Account_Type,Balance,Open_Date,Status)
VALUES
(100000000001,1,1,'Savings',50000,'2022-01-01','Active'),
(100000000002,2,2,'Savings',65000,'2022-01-02','Active'),
(100000000003,3,3,'Current',80000,'2022-01-03','Active'),
(100000000004,4,4,'Savings',72000,'2022-01-04','Active'),
(100000000005,5,5,'Current',95000,'2022-01-05','Active'),
(100000000006,6,6,'Savings',25000,'2022-01-06','Active'),
(100000000007,7,7,'Savings',120000,'2022-01-07','Active'),
(100000000008,8,8,'Current',67000,'2022-01-08','Active'),
(100000000009,9,9,'Savings',43000,'2022-01-09','Active'),
(100000000010,10,10,'Savings',89000,'2022-01-10','Active'),
(100000000011,11,11,'Current',55000,'2022-01-11','Active'),
(100000000012,12,12,'Savings',78000,'2022-01-12','Active'),
(100000000013,13,13,'Savings',99000,'2022-01-13','Active'),
(100000000014,14,14,'Current',45000,'2022-01-14','Active'),
(100000000015,15,15,'Savings',61000,'2022-01-15','Active'),
(100000000016,16,16,'Savings',53000,'2022-01-16','Active'),
(100000000017,17,17,'Current',87000,'2022-01-17','Active'),
(100000000018,18,18,'Savings',76000,'2022-01-18','Active'),
(100000000019,19,19,'Current',102000,'2022-01-19','Active'),
(100000000020,20,20,'Savings',34000,'2022-01-20','Active');
INSERT INTO Bank_Transaction
(Account_No,Transaction_Type,Amount,Transaction_Date,Description)
VALUES
(100000000001,'Deposit',5000,'2024-01-01 10:00:00','Cash Deposit'),
(100000000002,'Withdraw',2000,'2024-01-02 11:00:00','ATM Withdrawal'),
(100000000003,'Deposit',10000,'2024-01-03 09:30:00','Cheque Deposit'),
(100000000004,'Transfer',3000,'2024-01-04 12:00:00','NEFT Transfer'),
(100000000005,'Deposit',4500,'2024-01-05 10:15:00','Cash Deposit'),
(100000000006,'Withdraw',2500,'2024-01-06 02:00:00','ATM Withdrawal'),
(100000000007,'Deposit',6000,'2024-01-07 01:20:00','Salary Credit'),
(100000000008,'Transfer',3500,'2024-01-08 11:40:00','Fund Transfer'),
(100000000009,'Deposit',7000,'2024-01-09 10:10:00','Cash Deposit'),
(100000000010,'Withdraw',5000,'2024-01-10 09:45:00','ATM Withdrawal'),
(100000000011,'Deposit',9000,'2024-01-11 11:25:00','Cheque Deposit'),
(100000000012,'Transfer',8000,'2024-01-12 03:00:00','RTGS'),
(100000000013,'Deposit',5500,'2024-01-13 10:30:00','Cash Deposit'),
(100000000014,'Withdraw',1200,'2024-01-14 12:45:00','ATM Withdrawal'),
(100000000015,'Deposit',4000,'2024-01-15 01:00:00','Cash Deposit'),
(100000000016,'Transfer',6700,'2024-01-16 02:20:00','IMPS'),
(100000000017,'Deposit',8500,'2024-01-17 11:10:00','Salary Credit'),
(100000000018,'Withdraw',2800,'2024-01-18 09:55:00','ATM Withdrawal'),
(100000000019,'Deposit',7300,'2024-01-19 10:40:00','Cash Deposit'),
(100000000020,'Transfer',9000,'2024-01-20 03:15:00','Online Transfer');
INSERT INTO Loan
(Customer_ID,Loan_Type,Loan_Amount,Interest_Rate,Loan_Date,Status)
VALUES
(1,'Home Loan',2500000,8.5,'2023-01-10','Approved'),
(2,'Car Loan',700000,9.2,'2023-02-12','Approved'),
(3,'Education Loan',500000,7.8,'2023-03-15','Approved'),
(4,'Personal Loan',300000,11.5,'2023-04-18','Pending'),
(5,'Gold Loan',200000,10.5,'2023-05-20','Approved'),
(6,'Business Loan',1500000,12.0,'2023-06-22','Approved'),
(7,'Home Loan',2800000,8.7,'2023-07-11','Approved'),
(8,'Car Loan',900000,9.4,'2023-08-13','Pending'),
(9,'Education Loan',450000,7.5,'2023-09-17','Approved'),
(10,'Personal Loan',350000,11.8,'2023-10-21','Rejected'),
(11,'Gold Loan',250000,10.2,'2023-11-15','Approved'),
(12,'Business Loan',1200000,11.9,'2023-12-18','Approved'),
(13,'Home Loan',3000000,8.3,'2024-01-11','Pending'),
(14,'Car Loan',800000,9.1,'2024-01-13','Approved'),
(15,'Education Loan',600000,7.6,'2024-01-15','Approved'),
(16,'Personal Loan',450000,11.2,'2024-01-18','Approved'),
(17,'Gold Loan',175000,10.0,'2024-01-20','Approved'),
(18,'Business Loan',950000,11.4,'2024-01-22','Pending'),
(19,'Home Loan',2700000,8.6,'2024-01-25','Approved'),
(20,'Car Loan',750000,9.3,'2024-01-28','Approved');
INSERT INTO Card
(Account_No,Card_Number,Card_Type,Expiry_Date,CVV)
VALUES
(100000000001,'4111111111110001','Debit','2028-01-31','101'),
(100000000002,'4111111111110002','Credit','2028-02-28','102'),
(100000000003,'4111111111110003','Debit','2028-03-31','103'),
(100000000004,'4111111111110004','Credit','2028-04-30','104'),
(100000000005,'4111111111110005','Debit','2028-05-31','105'),
(100000000006,'4111111111110006','Credit','2028-06-30','106'),
(100000000007,'4111111111110007','Debit','2028-07-31','107'),
(100000000008,'4111111111110008','Credit','2028-08-31','108'),
(100000000009,'4111111111110009','Debit','2028-09-30','109'),
(100000000010,'4111111111110010','Credit','2028-10-31','110'),
(100000000011,'4111111111110011','Debit','2028-11-30','111'),
(100000000012,'4111111111110012','Credit','2028-12-31','112'),
(100000000013,'4111111111110013','Debit','2029-01-31','113'),
(100000000014,'4111111111110014','Credit','2029-02-28','114'),
(100000000015,'4111111111110015','Debit','2029-03-31','115'),
(100000000016,'4111111111110016','Credit','2029-04-30','116'),
(100000000017,'4111111111110017','Debit','2029-05-31','117'),
(100000000018,'4111111111110018','Credit','2029-06-30','118'),
(100000000019,'4111111111110019','Debit','2029-07-31','119'),
(100000000020,'4111111111110020','Credit','2029-08-31','120');
INSERT INTO ATM
(Location,Branch_ID,Cash_Available)
VALUES
('Chennai Central',1,2500000),
('Coimbatore Bus Stand',2,1800000),
('Madurai Junction',3,2200000),
('Trichy Chatram',4,1700000),
('Salem New Bus Stand',5,2000000),
('Erode Railway Station',6,1600000),
('Vellore Fort',7,2100000),
('Tirunelveli Town',8,1900000),
('Thoothukudi Port',9,1750000),
('Kanchipuram Temple',10,1650000),
('Karur Market',11,1800000),
('Namakkal Bus Stand',12,1950000),
('Dharmapuri Main Road',13,1700000),
('Cuddalore Beach Road',14,1850000),
('Nagapattinam Port',15,1600000),
('Thanjavur Temple',16,2150000),
('Dindigul Bus Stand',17,1750000),
('Sivagangai Market',18,1550000),
('Virudhunagar Junction',19,1800000),
('Hosur SIPCOT',20,2250000);
INSERT INTO ATM_Transaction
(ATM_ID,Account_No,Amount,Transaction_Date)
VALUES
(1,100000000001,2000,'2024-01-01 10:30:00'),
(2,100000000002,5000,'2024-01-02 11:20:00'),
(3,100000000003,3000,'2024-01-03 09:45:00'),
(4,100000000004,1500,'2024-01-04 12:15:00'),
(5,100000000005,4000,'2024-01-05 01:10:00'),
(6,100000000006,2500,'2024-01-06 11:30:00'),
(7,100000000007,3500,'2024-01-07 02:00:00'),
(8,100000000008,2000,'2024-01-08 10:15:00'),
(9,100000000009,5000,'2024-01-09 09:20:00'),
(10,100000000010,1500,'2024-01-10 03:10:00'),
(11,100000000011,2500,'2024-01-11 12:45:00'),
(12,100000000012,3500,'2024-01-12 11:25:00'),
(13,100000000013,4000,'2024-01-13 10:10:00'),
(14,100000000014,2000,'2024-01-14 02:35:00'),
(15,100000000015,3000,'2024-01-15 09:55:00'),
(16,100000000016,5000,'2024-01-16 01:15:00'),
(17,100000000017,2500,'2024-01-17 10:40:00'),
(18,100000000018,4500,'2024-01-18 11:50:00'),
(19,100000000019,3000,'2024-01-19 12:20:00'),
(20,100000000020,2000,'2024-01-20 01:45:00');
INSERT INTO Beneficiary
(Customer_ID,Beneficiary_Name,Beneficiary_Account,IFSC)
VALUES
(1,'Rahul Kumar',200000000001,'SBIN0002001'),
(2,'Priya Sharma',200000000002,'SBIN0002002'),
(3,'Vijay Kumar',200000000003,'SBIN0002003'),
(4,'Anitha Devi',200000000004,'SBIN0002004'),
(5,'Ramesh',200000000005,'SBIN0002005'),
(6,'Suresh',200000000006,'SBIN0002006'),
(7,'Deepa',200000000007,'SBIN0002007'),
(8,'Ganesh',200000000008,'SBIN0002008'),
(9,'Meena',200000000009,'SBIN0002009'),
(10,'Arun',200000000010,'SBIN0002010'),
(11,'Hari',200000000011,'SBIN0002011'),
(12,'Karthik',200000000012,'SBIN0002012'),
(13,'Lakshmi',200000000013,'SBIN0002013'),
(14,'Divya',200000000014,'SBIN0002014'),
(15,'Ajay',200000000015,'SBIN0002015'),
(16,'Nisha',200000000016,'SBIN0002016'),
(17,'Pooja',200000000017,'SBIN0002017'),
(18,'Keerthi',200000000018,'SBIN0002018'),
(19,'Mohan',200000000019,'SBIN0002019'),
(20,'John',200000000020,'SBIN0002020');
INSERT INTO Fund_Transfer
(From_Account,To_Account,Amount,Transfer_Date,Status)
VALUES
(100000000001,100000000002,5000,'2024-02-01 10:00:00','Success'),
(100000000002,100000000003,3000,'2024-02-02 11:00:00','Success'),
(100000000003,100000000004,2500,'2024-02-03 09:45:00','Success'),
(100000000004,100000000005,7000,'2024-02-04 12:10:00','Pending'),
(100000000005,100000000006,4500,'2024-02-05 02:15:00','Success'),
(100000000006,100000000007,5000,'2024-02-06 10:20:00','Success'),
(100000000007,100000000008,6000,'2024-02-07 11:30:00','Success'),
(100000000008,100000000009,3500,'2024-02-08 01:25:00','Failed'),
(100000000009,100000000010,2500,'2024-02-09 09:15:00','Success'),
(100000000010,100000000011,8000,'2024-02-10 03:00:00','Success'),
(100000000011,100000000012,5500,'2024-02-11 12:40:00','Success'),
(100000000012,100000000013,4000,'2024-02-12 10:10:00','Pending'),
(100000000013,100000000014,6500,'2024-02-13 11:20:00','Success'),
(100000000014,100000000015,7000,'2024-02-14 02:30:00','Success'),
(100000000015,100000000016,2000,'2024-02-15 09:40:00','Success'),
(100000000016,100000000017,3000,'2024-02-16 01:10:00','Failed'),
(100000000017,100000000018,4500,'2024-02-17 11:45:00','Success'),
(100000000018,100000000019,3500,'2024-02-18 12:50:00','Success'),
(100000000019,100000000020,5000,'2024-02-19 10:35:00','Pending'),
(100000000020,100000000001,2500,'2024-02-20 02:15:00','Success');
INSERT INTO Cheque_Book
(Account_No,Issue_Date,Leaves_Issued,Status)
VALUES
(100000000001,'2024-01-01',25,'Issued'),
(100000000002,'2024-01-02',25,'Issued'),
(100000000003,'2024-01-03',50,'Issued'),
(100000000004,'2024-01-04',25,'Issued'),
(100000000005,'2024-01-05',50,'Issued'),
(100000000006,'2024-01-06',25,'Issued'),
(100000000007,'2024-01-07',25,'Issued'),
(100000000008,'2024-01-08',50,'Issued'),
(100000000009,'2024-01-09',25,'Issued'),
(100000000010,'2024-01-10',25,'Issued'),
(100000000011,'2024-01-11',50,'Issued'),
(100000000012,'2024-01-12',25,'Issued'),
(100000000013,'2024-01-13',25,'Issued'),
(100000000014,'2024-01-14',50,'Issued'),
(100000000015,'2024-01-15',25,'Issued'),
(100000000016,'2024-01-16',25,'Issued'),
(100000000017,'2024-01-17',50,'Issued'),
(100000000018,'2024-01-18',25,'Issued'),
(100000000019,'2024-01-19',50,'Issued'),
(100000000020,'2024-01-20',25,'Issued');
INSERT INTO Fixed_Deposit
(Customer_ID,Amount,Interest,Start_Date,Maturity_Date)
VALUES
(1,100000,6.5,'2024-01-01','2025-01-01'),
(2,200000,6.8,'2024-01-02','2025-01-02'),
(3,150000,6.7,'2024-01-03','2025-01-03'),
(4,250000,7.0,'2024-01-04','2025-01-04'),
(5,120000,6.4,'2024-01-05','2025-01-05'),
(6,175000,6.6,'2024-01-06','2025-01-06'),
(7,300000,7.2,'2024-01-07','2025-01-07'),
(8,225000,6.9,'2024-01-08','2025-01-08'),
(9,130000,6.5,'2024-01-09','2025-01-09'),
(10,180000,6.8,'2024-01-10','2025-01-10'),
(11,210000,7.0,'2024-01-11','2025-01-11'),
(12,160000,6.7,'2024-01-12','2025-01-12'),
(13,275000,7.1,'2024-01-13','2025-01-13'),
(14,190000,6.8,'2024-01-14','2025-01-14'),
(15,240000,7.0,'2024-01-15','2025-01-15'),
(16,170000,6.6,'2024-01-16','2025-01-16'),
(17,310000,7.3,'2024-01-17','2025-01-17'),
(18,220000,6.9,'2024-01-18','2025-01-18'),
(19,260000,7.1,'2024-01-19','2025-01-19'),
(20,140000,6.5,'2024-01-20','2025-01-20');
INSERT INTO Locker
(Customer_ID,Locker_Number,Rent,Status)
VALUES
(1,'L101',2000,'Occupied'),
(2,'L102',2000,'Occupied'),
(3,'L103',2500,'Occupied'),
(4,'L104',2000,'Occupied'),
(5,'L105',2500,'Occupied'),
(6,'L106',2000,'Vacant'),
(7,'L107',3000,'Occupied'),
(8,'L108',2500,'Occupied'),
(9,'L109',2000,'Occupied'),
(10,'L110',2000,'Vacant'),
(11,'L111',3000,'Occupied'),
(12,'L112',2500,'Occupied'),
(13,'L113',2000,'Occupied'),
(14,'L114',3000,'Occupied'),
(15,'L115',2500,'Occupied'),
(16,'L116',2000,'Vacant'),
(17,'L117',3000,'Occupied'),
(18,'L118',2500,'Occupied'),
(19,'L119',2000,'Occupied'),
(20,'L120',2500,'Occupied');
INSERT INTO Login
(Customer_ID,Username,Password,Last_Login)
VALUES
(1,'arun01','Arun@123','2024-02-01 09:15:00'),
(2,'priya02','Priya@123','2024-02-02 10:10:00'),
(3,'rahul03','Rahul@123','2024-02-03 08:30:00'),
(4,'meena04','Meena@123','2024-02-04 11:20:00'),
(5,'vijay05','Vijay@123','2024-02-05 02:00:00'),
(6,'anitha06','Anitha@123','2024-02-06 09:00:00'),
(7,'suresh07','Suresh@123','2024-02-07 07:45:00'),
(8,'divya08','Divya@123','2024-02-08 01:25:00'),
(9,'karthik09','Karthik@123','2024-02-09 04:10:00'),
(10,'nisha10','Nisha@123','2024-02-10 10:30:00'),
(11,'ajay11','Ajay@123','2024-02-11 09:00:00'),
(12,'rani12','Rani@123','2024-02-12 09:45:00'),
(13,'hari13','Hari@123','2024-02-13 08:20:00'),
(14,'keerthi14','Keerthi@123','2024-02-14 11:15:00'),
(15,'manoj15','Manoj@123','2024-02-15 01:40:00'),
(16,'pooja16','Pooja@123','2024-02-16 09:35:00'),
(17,'ramesh17','Ramesh@123','2024-02-17 07:50:00'),
(18,'lakshmi18','Lakshmi@123','2024-02-18 10:55:00'),
(19,'ganesh19','Ganesh@123','2024-02-19 12:15:00'),
(20,'deepa20','Deepa@123','2024-02-20 03:00:00');
INSERT INTO Payment
(Account_No,Bill_Type,Amount,Payment_Date)
VALUES
(100000000001,'Electricity',1200,'2024-02-01'),
(100000000002,'Water',800,'2024-02-02'),
(100000000003,'Gas',950,'2024-02-03'),
(100000000004,'Mobile',699,'2024-02-04'),
(100000000005,'Internet',999,'2024-02-05'),
(100000000006,'Insurance',5000,'2024-02-06'),
(100000000007,'Electricity',1350,'2024-02-07'),
(100000000008,'Water',750,'2024-02-08'),
(100000000009,'Mobile',599,'2024-02-09'),
(100000000010,'Internet',1099,'2024-02-10'),
(100000000011,'Gas',880,'2024-02-11'),
(100000000012,'Insurance',6500,'2024-02-12'),
(100000000013,'Electricity',1450,'2024-02-13'),
(100000000014,'Water',920,'2024-02-14'),
(100000000015,'Mobile',499,'2024-02-15'),
(100000000016,'Internet',899,'2024-02-16'),
(100000000017,'Gas',1050,'2024-02-17'),
(100000000018,'Insurance',7200,'2024-02-18'),
(100000000019,'Electricity',1550,'2024-02-19'),
(100000000020,'Water',850,'2024-02-20');
INSERT INTO Audit_Log
(Table_Name,Operation_Type,Operation_Date,User_Name)
VALUES
('Customer','INSERT','2024-01-01 09:00:00','admin'),
('Account','INSERT','2024-01-02 10:00:00','admin'),
('Loan','UPDATE','2024-01-03 11:00:00','manager'),
('Payment','INSERT','2024-01-04 12:00:00','cashier'),
('Card','UPDATE','2024-01-05 01:00:00','admin'),
('Customer','DELETE','2024-01-06 02:00:00','manager'),
('Fund_Transfer','INSERT','2024-01-07 03:00:00','system'),
('ATM','UPDATE','2024-01-08 04:00:00','admin'),
('Cheque_Book','INSERT','2024-01-09 05:00:00','cashier'),
('Locker','UPDATE','2024-01-10 06:00:00','manager'),
('Login','INSERT','2024-01-11 07:00:00','system'),
('Payment','UPDATE','2024-01-12 08:00:00','cashier'),
('FD','INSERT','2024-01-13 09:00:00','admin'),
('Loan','INSERT','2024-01-14 10:00:00','manager'),
('Customer','UPDATE','2024-01-15 11:00:00','admin'),
('Beneficiary','INSERT','2024-01-16 12:00:00','system'),
('Transaction','INSERT','2024-01-17 01:00:00','cashier'),
('ATM_Transaction','INSERT','2024-01-18 02:00:00','system'),
('Card','DELETE','2024-01-19 03:00:00','admin'),
('Payment','INSERT','2024-01-20 04:00:00','cashier');
INSERT INTO Nominee
(Customer_ID,Nominee_Name,Relationship,Phone)
VALUES
(1,'Ravi','Father','9800000001'),
(2,'Latha','Mother','9800000002'),
(3,'Kiran','Brother','9800000003'),
(4,'Anu','Sister','9800000004'),
(5,'Suresh','Father','9800000005'),
(6,'Lakshmi','Mother','9800000006'),
(7,'Deepa','Wife','9800000007'),
(8,'Ganesh','Brother','9800000008'),
(9,'Meena','Mother','9800000009'),
(10,'Ramesh','Father','9800000010'),
(11,'Hari','Brother','9800000011'),
(12,'Pooja','Sister','9800000012'),
(13,'Ajay','Father','9800000013'),
(14,'Divya','Mother','9800000014'),
(15,'Keerthi','Wife','9800000015'),
(16,'Mohan','Brother','9800000016'),
(17,'Nisha','Mother','9800000017'),
(18,'Vijay','Father','9800000018'),
(19,'John','Brother','9800000019'),
(20,'Priya','Mother','9800000020');
SELECT * FROM Customer;
SELECT * FROM Branch;
SELECT * FROM Account;
SELECT
c.Customer_ID,
c.First_Name,
c.Last_Name,
b.Branch_Name,
b.City
FROM Customer c
INNER JOIN Branch b
ON c.Branch_ID=b.Branch_ID;
SELECT
e.Emp_Name,
e.Designation,
b.Branch_Name
FROM Employee e
INNER JOIN Branch b
ON e.Branch_ID=b.Branch_ID;
SELECT
c.First_Name,
c.Last_Name,
a.Account_No,
a.Account_Type,
a.Balance
FROM Customer c
JOIN Account a
ON c.Customer_ID=a.Customer_ID;
SELECT
c.First_Name,
a.Account_No,
t.Transaction_Type,
t.Amount,
t.Transaction_Date
FROM Customer c
JOIN Account a
ON c.Customer_ID=a.Customer_ID
JOIN Bank_Transaction t
ON a.Account_No=t.Account_No;
SELECT *
FROM Account
WHERE Balance>70000;
SELECT *
FROM Account
WHERE Account_Type='Savings';
SELECT *
FROM Account
WHERE Account_Type='Current';
SELECT
SUM(Balance) AS Total_Balance
FROM Account;
SELECT
AVG(Balance) AS Average_Balance
FROM Account;
SELECT
MAX(Balance) AS Highest_Balance
FROM Account;
SELECT
MIN(Balance) AS Lowest_Balance
FROM Account;
SELECT COUNT(*) AS Total_Customers
FROM Customer;
SELECT
Branch_ID,
COUNT(Customer_ID) AS Total_Customers
FROM Customer
GROUP BY Branch_ID;
SELECT
Branch_ID,
COUNT(Customer_ID)
FROM Customer
GROUP BY Branch_ID
HAVING COUNT(Customer_ID)>=1;
SELECT
c.First_Name,
l.Loan_Type,
l.Loan_Amount
FROM Customer c
JOIN Loan l
ON c.Customer_ID=l.Customer_ID;
SELECT
Card_Number,
Card_Type
FROM Card
WHERE Card_Type='Debit';
SELECT
Card_Number,
Card_Type
FROM Card
WHERE Card_Type='Credit';
SELECT *
FROM Loan
WHERE Loan_Amount>1000000;
SELECT
Customer_ID,
Amount,
Interest
FROM Fixed_Deposit;
SELECT *
FROM Payment;
SELECT *
FROM ATM_Transaction;
SELECT *
FROM Fund_Transfer;
SELECT
c.First_Name,
a.Account_No
FROM Customer c
LEFT JOIN Account a
ON c.Customer_ID=a.Customer_ID;
SELECT
c.First_Name,
a.Account_No
FROM Customer c
RIGHT JOIN Account a
ON c.Customer_ID=a.Customer_ID;
SELECT
c.First_Name,
b.Branch_Name
FROM Customer c
CROSS JOIN Branch b;
SELECT
c1.First_Name AS Customer1,
c2.First_Name AS Customer2,
c1.Branch_ID
FROM Customer c1
JOIN Customer c2
ON c1.Branch_ID=c2.Branch_ID
AND c1.Customer_ID<c2.Customer_ID;
SELECT
c.First_Name,
a.Account_No
FROM Customer c
LEFT JOIN Account a
ON c.Customer_ID=a.Customer_ID

UNION

SELECT
c.First_Name,
a.Account_No
FROM Customer c
RIGHT JOIN Account a
ON c.Customer_ID=a.Customer_ID;
SELECT
Account_No,
Balance,
CASE
WHEN Balance>=100000 THEN 'Premium'
WHEN Balance>=50000 THEN 'Gold'
ELSE 'Silver'
END AS Customer_Category
FROM Account;
SELECT *
FROM Account
WHERE Balance>(
SELECT AVG(Balance)
FROM Account
);
SELECT *
FROM Account a
WHERE Balance>(
SELECT AVG(Balance)
FROM Account
WHERE Branch_ID=a.Branch_ID
);
CREATE VIEW Customer_Account_View AS
SELECT
c.First_Name,
c.Last_Name,
a.Account_No,
a.Balance
FROM Customer c
JOIN Account a
ON c.Customer_ID=a.Customer_ID;
SELECT * FROM Customer_Account_View;
SELECT
c.First_Name,
a.Balance
FROM Customer c
JOIN Account a
ON c.Customer_ID=a.Customer_ID
ORDER BY a.Balance DESC;
DELIMITER $$


