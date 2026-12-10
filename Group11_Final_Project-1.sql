-- =====================================================================
-- IS 320 Final Project - Personal Finance Management System
-- Group 11: Bill Nguyen, Elias Ali, Fabricio Rodriguez, Sriman Rajkumar
-- Oracle SQL script: DROP, CREATE TABLE, INSERT, SELECT, UPDATE
-- =====================================================================

-- PART 0: Clean up old tables (errors here are fine on the first run)
DROP TABLE Income;
DROP TABLE Expense;
DROP TABLE Transactions;
DROP TABLE Budget;
DROP TABLE Financial_Goal;
DROP TABLE Account;
DROP TABLE Category;
DROP TABLE App_User;

-- PART 1: Create the tables (3NF, with data types and constraints)

CREATE TABLE App_User (
    User_ID        NUMBER(6)      NOT NULL,
    FName          VARCHAR2(30)   NOT NULL,
    LName          VARCHAR2(30)   NOT NULL,
    Email_Address  VARCHAR2(100)  NOT NULL,
    Phone_Number   VARCHAR2(15),
    CONSTRAINT App_User_PK PRIMARY KEY (User_ID),
    CONSTRAINT App_User_Email_UK UNIQUE (Email_Address)
);

CREATE TABLE Account (
    Account_ID     NUMBER(8)      NOT NULL,
    User_ID        NUMBER(6)      NOT NULL,
    Account_Name   VARCHAR2(50)   NOT NULL,
    Account_Type   VARCHAR2(20)   NOT NULL,
    CONSTRAINT Account_PK PRIMARY KEY (Account_ID),
    CONSTRAINT Account_User_FK FOREIGN KEY (User_ID) REFERENCES App_User (User_ID),
    CONSTRAINT Account_Type_CK CHECK (Account_Type IN ('Checking', 'Savings', 'Credit Card'))
);

CREATE TABLE Category (
    Category_ID      NUMBER(4)     NOT NULL,
    Category_Name    VARCHAR2(40)  NOT NULL,
    Category_Type    VARCHAR2(10)  NOT NULL,
    Category_Status  VARCHAR2(10)  DEFAULT 'Active' NOT NULL,
    CONSTRAINT Category_PK PRIMARY KEY (Category_ID),
    CONSTRAINT Category_Name_UK UNIQUE (Category_Name),
    CONSTRAINT Category_Type_CK CHECK (Category_Type IN ('Income', 'Expense')),
    CONSTRAINT Category_Status_CK CHECK (Category_Status IN ('Active', 'Retired'))
);

CREATE TABLE Transactions (
    Transaction_ID           NUMBER(10)     NOT NULL,
    Account_ID               NUMBER(8)      NOT NULL,
    Category_ID              NUMBER(4)      NOT NULL,
    Transaction_Amount       NUMBER(10,2)   NOT NULL,
    Transaction_Date         DATE           NOT NULL,
    Transaction_Description  VARCHAR2(100),
    Transaction_Type         VARCHAR2(10)   NOT NULL,
    Is_Recurring             CHAR(1)        DEFAULT 'N' NOT NULL,
    CONSTRAINT Transactions_PK PRIMARY KEY (Transaction_ID),
    CONSTRAINT Transactions_Account_FK FOREIGN KEY (Account_ID) REFERENCES Account (Account_ID),
    CONSTRAINT Transactions_Category_FK FOREIGN KEY (Category_ID) REFERENCES Category (Category_ID),
    CONSTRAINT Transactions_Amount_CK CHECK (Transaction_Amount > 0),
    CONSTRAINT Transactions_Type_CK CHECK (Transaction_Type IN ('Income', 'Expense')),
    CONSTRAINT Transactions_Recurring_CK CHECK (Is_Recurring IN ('Y', 'N'))
);

CREATE TABLE Income (
    Transaction_ID  NUMBER(10)    NOT NULL,
    Income_Source   VARCHAR2(60)  NOT NULL,
    CONSTRAINT Income_PK PRIMARY KEY (Transaction_ID),
    CONSTRAINT Income_Transactions_FK FOREIGN KEY (Transaction_ID) REFERENCES Transactions (Transaction_ID)
);

CREATE TABLE Expense (
    Transaction_ID  NUMBER(10)    NOT NULL,
    Merchant_Name   VARCHAR2(60)  NOT NULL,
    CONSTRAINT Expense_PK PRIMARY KEY (Transaction_ID),
    CONSTRAINT Expense_Transactions_FK FOREIGN KEY (Transaction_ID) REFERENCES Transactions (Transaction_ID)
);

CREATE TABLE Budget (
    Budget_ID            NUMBER(8)     NOT NULL,
    User_ID              NUMBER(6)     NOT NULL,
    Category_ID          NUMBER(4)     NOT NULL,
    Budget_Amount        NUMBER(10,2)  NOT NULL,
    Start_Date           DATE          NOT NULL,
    End_Date             DATE          NOT NULL,
    Alert_Threshold_Pct  NUMBER(3)     DEFAULT 80 NOT NULL,
    CONSTRAINT Budget_PK PRIMARY KEY (Budget_ID),
    CONSTRAINT Budget_User_FK FOREIGN KEY (User_ID) REFERENCES App_User (User_ID),
    CONSTRAINT Budget_Category_FK FOREIGN KEY (Category_ID) REFERENCES Category (Category_ID),
    CONSTRAINT Budget_Amount_CK CHECK (Budget_Amount > 0),
    CONSTRAINT Budget_Dates_CK CHECK (End_Date > Start_Date),
    CONSTRAINT Budget_Alert_CK CHECK (Alert_Threshold_Pct BETWEEN 1 AND 100)
);

CREATE TABLE Financial_Goal (
    Goal_ID         NUMBER(8)     NOT NULL,
    User_ID         NUMBER(6)     NOT NULL,
    Goal_Name       VARCHAR2(50)  NOT NULL,
    Target_Amount   NUMBER(10,2)  NOT NULL,
    Current_Amount  NUMBER(10,2)  DEFAULT 0 NOT NULL,
    Target_Date     DATE,
    Status          VARCHAR2(15)  DEFAULT 'In Progress' NOT NULL,
    CONSTRAINT Financial_Goal_PK PRIMARY KEY (Goal_ID),
    CONSTRAINT Financial_Goal_User_FK FOREIGN KEY (User_ID) REFERENCES App_User (User_ID),
    CONSTRAINT Financial_Goal_Target_CK CHECK (Target_Amount > 0),
    CONSTRAINT Financial_Goal_Current_CK CHECK (Current_Amount >= 0),
    CONSTRAINT Financial_Goal_Status_CK CHECK (Status IN ('In Progress', 'Completed', 'Cancelled'))
);

CREATE INDEX Account_User_IDX ON Account (User_ID);
CREATE INDEX Transactions_Account_IDX ON Transactions (Account_ID);
CREATE INDEX Transactions_Category_IDX ON Transactions (Category_ID);
CREATE INDEX Transactions_Date_IDX ON Transactions (Transaction_Date);
CREATE INDEX Budget_User_Category_IDX ON Budget (User_ID, Category_ID);
CREATE INDEX Financial_Goal_User_IDX ON Financial_Goal (User_ID);

-- PART 2: Populate the tables
-- App_User (10 rows)
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (1, 'Maya', 'Thompson', 'maya.thompson@example.com', '410-555-0101');
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (2, 'Jordan', 'Lee', 'jordan.lee@example.com', '410-555-0102');
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (3, 'Aisha', 'Bello', 'aisha.bello@example.com', '410-555-0103');
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (4, 'Carlos', 'Mendez', 'carlos.mendez@example.com', '410-555-0104');
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (5, 'Priya', 'Nair', 'priya.nair@example.com', '410-555-0105');
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (6, 'Tyler', 'Brooks', 'tyler.brooks@example.com', '410-555-0106');
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (7, 'Hannah', 'Kim', 'hannah.kim@example.com', '410-555-0107');
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (8, 'Marcus', 'Green', 'marcus.green@example.com', '410-555-0108');
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (9, 'Sofia', 'Russo', 'sofia.russo@example.com', '410-555-0109');
INSERT INTO App_User (User_ID, FName, LName, Email_Address, Phone_Number) VALUES (10, 'Daniel', 'Osei', 'daniel.osei@example.com', '410-555-0110');

-- Category (12 rows)
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (1, 'Paycheck', 'Income', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (2, 'Freelance', 'Income', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (3, 'Groceries', 'Expense', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (4, 'Rent', 'Expense', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (5, 'Dining Out', 'Expense', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (6, 'Gas and Transportation', 'Expense', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (7, 'Utilities', 'Expense', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (8, 'Subscriptions', 'Expense', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (9, 'Entertainment', 'Expense', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (10, 'Shopping', 'Expense', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (11, 'Car Insurance', 'Expense', 'Active');
INSERT INTO Category (Category_ID, Category_Name, Category_Type, Category_Status) VALUES (12, 'Cable TV', 'Expense', 'Retired');

-- Account (12 rows)
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (101, 1, 'Everyday Checking', 'Checking');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (102, 1, 'Rewards Card', 'Credit Card');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (103, 2, 'Student Checking', 'Checking');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (104, 3, 'Main Checking', 'Checking');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (105, 3, 'Emergency Savings', 'Savings');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (106, 4, 'Everyday Checking', 'Checking');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (107, 5, 'Cash Back Card', 'Credit Card');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (108, 6, 'Student Checking', 'Checking');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (109, 7, 'Main Checking', 'Checking');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (110, 8, 'Everyday Checking', 'Checking');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (111, 9, 'Main Checking', 'Checking');
INSERT INTO Account (Account_ID, User_ID, Account_Name, Account_Type) VALUES (112, 10, 'Student Checking', 'Checking');

-- Transactions (60 rows)
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1001, 101, 1, 2400.00, DATE '2026-11-01', 'Bi-weekly paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1002, 101, 4, 1150.00, DATE '2026-11-01', 'November rent', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1003, 102, 3, 86.40, DATE '2026-11-04', 'Weekly groceries', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1004, 102, 5, 62.75, DATE '2026-11-07', 'Dinner with friends', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1005, 102, 3, 112.30, DATE '2026-11-12', 'Weekly groceries', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1006, 102, 5, 74.20, DATE '2026-11-15', 'Birthday dinner', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1007, 102, 8, 15.99, DATE '2026-11-10', 'Music streaming', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1008, 101, 1, 2400.00, DATE '2026-11-15', 'Bi-weekly paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1009, 102, 5, 48.10, DATE '2026-11-21', 'Takeout', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1010, 102, 3, 95.60, DATE '2026-11-24', 'Weekly groceries', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1011, 102, 3, 140.25, DATE '2026-10-18', 'Costco run', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1012, 103, 1, 1850.00, DATE '2026-11-06', 'Paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1013, 103, 5, 38.50, DATE '2026-11-08', 'Lunch', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1014, 103, 5, 29.75, DATE '2026-11-16', 'Coffee and snacks', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1015, 103, 6, 45.00, DATE '2026-11-09', 'Gas fill-up', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1016, 103, 5, 22.40, DATE '2026-11-22', 'Lunch', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1017, 104, 1, 2100.00, DATE '2026-11-05', 'Paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1018, 104, 2, 350.00, DATE '2026-11-12', 'Logo design gig', 'Income', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1019, 104, 3, 92.15, DATE '2026-11-06', 'Groceries', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1020, 104, 3, 104.80, DATE '2026-11-19', 'Groceries', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1021, 104, 7, 128.40, DATE '2026-11-10', 'Electric bill', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1022, 106, 1, 1650.00, DATE '2026-11-07', 'Paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1023, 106, 6, 52.30, DATE '2026-11-03', 'Gas fill-up', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1024, 106, 6, 48.90, DATE '2026-11-14', 'Gas fill-up', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1025, 106, 6, 61.20, DATE '2026-11-25', 'Gas fill-up', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1026, 106, 11, 142.00, DATE '2026-11-01', 'Monthly car insurance', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1027, 107, 10, 129.99, DATE '2026-11-11', 'Winter jacket', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1028, 107, 10, 84.50, DATE '2026-11-27', 'Black Friday order', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1029, 107, 8, 17.99, DATE '2026-11-05', 'Video streaming', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1030, 108, 1, 1500.00, DATE '2026-11-13', 'Paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1031, 108, 5, 33.60, DATE '2026-11-14', 'Lunch', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1032, 108, 5, 27.80, DATE '2026-11-20', 'Takeout', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1033, 108, 9, 60.00, DATE '2026-11-21', 'Concert tickets', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1034, 109, 1, 2250.00, DATE '2026-11-06', 'Paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1035, 109, 3, 141.20, DATE '2026-11-08', 'Groceries', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1036, 109, 3, 99.45, DATE '2026-11-22', 'Groceries', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1037, 109, 4, 1300.00, DATE '2026-11-01', 'November rent', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1038, 110, 1, 1950.00, DATE '2026-11-08', 'Paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1039, 110, 9, 45.00, DATE '2026-11-09', 'Movie night', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1040, 110, 9, 52.00, DATE '2026-11-23', 'Bowling', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1041, 110, 8, 11.99, DATE '2026-11-12', 'Video streaming', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1042, 111, 1, 2050.00, DATE '2026-11-04', 'Paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1043, 111, 5, 56.30, DATE '2026-11-10', 'Dinner', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1044, 111, 5, 41.75, DATE '2026-11-18', 'Coffee and snacks', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1045, 111, 7, 96.10, DATE '2026-11-15', 'Internet bill', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1046, 112, 1, 1700.00, DATE '2026-11-09', 'Paycheck', 'Income', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1047, 112, 3, 76.80, DATE '2026-11-10', 'Groceries', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1048, 112, 3, 88.25, DATE '2026-11-24', 'Groceries', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1049, 112, 8, 15.99, DATE '2026-11-02', 'Music streaming', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1050, 112, 6, 40.00, DATE '2026-11-16', 'Gas fill-up', 'Expense', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1051, 110, 12, 89.99, DATE '2026-09-15', 'Cable bill (before category was retired)', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1052, 105, 2, 200.00, DATE '2026-11-20', 'Tutoring income', 'Income', 'N');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1053, 101, 4, 1150.00, DATE '2026-10-01', 'October rent', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1054, 102, 8, 15.99, DATE '2026-10-10', 'Music streaming', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1055, 112, 8, 15.99, DATE '2026-10-02', 'Music streaming', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1056, 107, 8, 17.99, DATE '2026-10-05', 'Video streaming', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1057, 106, 11, 142.00, DATE '2026-10-01', 'Monthly car insurance', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1058, 104, 7, 119.85, DATE '2026-10-10', 'Electric bill', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1059, 109, 4, 1300.00, DATE '2026-10-01', 'October rent', 'Expense', 'Y');
INSERT INTO Transactions (Transaction_ID, Account_ID, Category_ID, Transaction_Amount, Transaction_Date, Transaction_Description, Transaction_Type, Is_Recurring) VALUES (1060, 111, 7, 96.10, DATE '2026-10-15', 'Internet bill', 'Expense', 'Y');

-- Income (12 rows, one for every Income transaction)
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1001, 'Northwind Logistics');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1008, 'Northwind Logistics');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1012, 'Harbor Point Hotel');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1017, 'Riverside Medical Center');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1018, 'Freelance client');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1022, 'Valley Auto Body');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1030, 'Campus Bookstore');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1034, 'Chesapeake Dental');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1038, 'Harbor Point Hotel');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1042, 'Northwind Logistics');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1046, 'Valley Auto Body');
INSERT INTO Income (Transaction_ID, Income_Source) VALUES (1052, 'Tutoring client');

-- Expense (48 rows, one for every Expense transaction)
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1002, 'Elm Court Apartments');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1003, 'Giant Food');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1004, 'Silver Diner');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1005, 'Wegmans');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1006, 'Cheesecake Factory');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1007, 'Spotify');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1009, 'Chipotle');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1010, 'Giant Food');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1011, 'Costco');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1013, 'Five Guys');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1014, 'Starbucks');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1015, 'Shell');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1016, 'Chick-fil-A');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1019, 'Aldi');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1020, 'Trader Joe''s');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1021, 'BGE');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1023, 'Exxon');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1024, 'Sunoco');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1025, 'Shell');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1026, 'GEICO');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1027, 'Target');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1028, 'Amazon');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1029, 'Netflix');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1031, 'Panera Bread');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1032, 'Chipotle');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1033, 'Ticketmaster');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1035, 'Wegmans');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1036, 'Giant Food');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1037, 'Oak Hill Residences');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1039, 'AMC Theatres');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1040, 'Bowlero');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1041, 'Hulu');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1043, 'Silver Diner');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1044, 'Starbucks');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1045, 'Verizon Fios');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1047, 'Aldi');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1048, 'Lidl');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1049, 'Spotify');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1050, 'BP');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1051, 'Comcast Xfinity');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1053, 'Elm Court Apartments');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1054, 'Spotify');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1055, 'Spotify');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1056, 'Netflix');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1057, 'GEICO');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1058, 'BGE');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1059, 'Oak Hill Residences');
INSERT INTO Expense (Transaction_ID, Merchant_Name) VALUES (1060, 'Verizon Fios');

-- Budget (12 rows)
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (201, 1, 3, 300.00, DATE '2026-11-01', DATE '2026-11-30', 80);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (202, 1, 5, 150.00, DATE '2026-11-01', DATE '2026-11-30', 80);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (203, 2, 5, 120.00, DATE '2026-11-01', DATE '2026-11-30', 80);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (204, 3, 3, 250.00, DATE '2026-11-01', DATE '2026-11-30', 80);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (205, 4, 6, 160.00, DATE '2026-11-01', DATE '2026-11-30', 75);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (206, 5, 10, 200.00, DATE '2026-11-01', DATE '2026-11-30', 80);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (207, 6, 5, 100.00, DATE '2026-11-01', DATE '2026-11-30', 80);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (208, 7, 3, 280.00, DATE '2026-11-01', DATE '2026-11-30', 90);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (209, 8, 9, 80.00, DATE '2026-11-01', DATE '2026-11-30', 80);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (210, 9, 5, 140.00, DATE '2026-11-01', DATE '2026-11-30', 80);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (211, 10, 3, 220.00, DATE '2026-11-01', DATE '2026-11-30', 80);
INSERT INTO Budget (Budget_ID, User_ID, Category_ID, Budget_Amount, Start_Date, End_Date, Alert_Threshold_Pct) VALUES (212, 1, 3, 300.00, DATE '2026-10-01', DATE '2026-10-31', 80);

-- Financial_Goal (10 rows)
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (301, 1, 'Emergency Fund', 3000.00, 1250.00, DATE '2027-06-30', 'In Progress');
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (302, 2, 'Spring Break Trip', 800.00, 420.00, DATE '2027-03-01', 'In Progress');
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (303, 3, 'Grad School Fund', 5000.00, 1800.00, DATE '2027-12-31', 'In Progress');
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (304, 4, 'New Laptop', 1200.00, 950.00, DATE '2027-01-15', 'In Progress');
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (305, 5, 'Pay Off Credit Card', 1500.00, 600.00, DATE '2027-04-30', 'In Progress');
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (306, 6, 'Next Semester Textbooks', 400.00, 260.00, DATE '2027-01-20', 'In Progress');
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (307, 7, 'Concert Tickets', 300.00, 300.00, DATE '2026-12-15', 'In Progress');
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (308, 8, 'Car Down Payment', 4000.00, 2100.00, DATE '2027-08-01', 'In Progress');
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (309, 9, 'New Phone', 900.00, 610.00, DATE '2027-02-28', 'In Progress');
INSERT INTO Financial_Goal (Goal_ID, User_ID, Goal_Name, Target_Amount, Current_Amount, Target_Date, Status) VALUES (310, 10, 'Holiday Gifts', 500.00, 500.00, DATE '2026-12-20', 'Completed');

COMMIT;

-- PART 3: Show the populated tables (for screenshots)
SELECT * FROM App_User ORDER BY User_ID;
SELECT * FROM Account ORDER BY Account_ID;
SELECT * FROM Category ORDER BY Category_ID;
SELECT * FROM Transactions ORDER BY Transaction_ID;
SELECT * FROM Income ORDER BY Transaction_ID;
SELECT * FROM Expense ORDER BY Transaction_ID;
SELECT * FROM Budget ORDER BY Budget_ID;
SELECT * FROM Financial_Goal ORDER BY Goal_ID;

-- PART 4: Business analytics queries
-- Query 1: Which spending categories took the most money in November 2026?
SELECT c.Category_Name,
       COUNT(t.Transaction_ID)            AS Num_Purchases,
       SUM(t.Transaction_Amount)          AS Total_Spent,
       ROUND(AVG(t.Transaction_Amount), 2) AS Avg_Purchase
FROM Transactions t
JOIN Category c ON t.Category_ID = c.Category_ID
WHERE t.Transaction_Type = 'Expense'
  AND t.Transaction_Date BETWEEN DATE '2026-11-01' AND DATE '2026-11-30'
GROUP BY c.Category_Name
ORDER BY Total_Spent DESC;

-- Query 2: Which users are over (or close to) their November budgets?
SELECT u.FName, u.LName,
       c.Category_Name,
       b.Budget_Amount,
       SUM(t.Transaction_Amount) AS Amount_Spent,
       ROUND(SUM(t.Transaction_Amount) / b.Budget_Amount * 100, 1) AS Pct_Used
FROM Budget b
JOIN App_User u     ON b.User_ID = u.User_ID
JOIN Category c     ON b.Category_ID = c.Category_ID
JOIN Account a      ON a.User_ID = b.User_ID
JOIN Transactions t ON t.Account_ID = a.Account_ID
WHERE t.Transaction_Type = 'Expense'
  AND t.Category_ID = b.Category_ID
  AND t.Transaction_Date BETWEEN b.Start_Date AND b.End_Date
  AND b.Start_Date = DATE '2026-11-01'
GROUP BY u.FName, u.LName, c.Category_Name, b.Budget_Amount
ORDER BY Pct_Used DESC;

-- Query 3: How much did each user spend in November 2026, and how big is their average purchase?
SELECT u.FName, u.LName,
       COUNT(t.Transaction_ID)             AS Num_Purchases,
       SUM(t.Transaction_Amount)           AS Total_Spent,
       ROUND(AVG(t.Transaction_Amount), 2) AS Avg_Purchase
FROM App_User u
JOIN Account a      ON u.User_ID = a.User_ID
JOIN Transactions t ON a.Account_ID = t.Account_ID
WHERE t.Transaction_Type = 'Expense'
  AND t.Transaction_Date BETWEEN DATE '2026-11-01' AND DATE '2026-11-30'
GROUP BY u.FName, u.LName
ORDER BY Total_Spent DESC;

-- Query 4: Which merchants do users pay over and over every month (recurring bills)?
SELECT e.Merchant_Name,
       c.Category_Name,
       COUNT(t.Transaction_ID)             AS Num_Charges,
       SUM(t.Transaction_Amount)           AS Total_Charged,
       ROUND(AVG(t.Transaction_Amount), 2) AS Avg_Charge
FROM Expense e
JOIN Transactions t ON e.Transaction_ID = t.Transaction_ID
JOIN Category c     ON t.Category_ID = c.Category_ID
WHERE t.Is_Recurring = 'Y'
GROUP BY e.Merchant_Name, c.Category_Name
ORDER BY Total_Charged DESC;

-- PART 5: Routine business updates
-- Before the updates
SELECT Goal_ID, Goal_Name, Target_Amount, Current_Amount, Status FROM Financial_Goal WHERE Goal_ID IN (304, 307);

-- Update 1: Carlos (User 4) moves $250 from his paycheck into his New Laptop goal.
UPDATE Financial_Goal
SET Current_Amount = Current_Amount + 250
WHERE Goal_ID = 304
  AND User_ID = 4;

-- Update 2: Mark every goal that has reached its target as Completed.
UPDATE Financial_Goal
SET Status = 'Completed'
WHERE Current_Amount >= Target_Amount
  AND Status = 'In Progress';

COMMIT;

-- After the updates
SELECT Goal_ID, Goal_Name, Target_Amount, Current_Amount, Status FROM Financial_Goal WHERE Goal_ID IN (304, 307);
