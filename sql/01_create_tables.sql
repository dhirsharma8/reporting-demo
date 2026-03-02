-- Create database
CREATE DATABASE ReportingDemo;
GO

USE ReportingDemo;
GO

-- Source transactions table
CREATE TABLE dbo.Transactions (
    TransactionID   BIGINT IDENTITY PRIMARY KEY,
    PolicyNumber    VARCHAR(20),
    TransactionType VARCHAR(20), -- ISSUE, ENDORSE, CANCEL
    Amount          DECIMAL(18,2),
    TransactionDate DATETIME2,
    CreatedAt       DATETIME2 DEFAULT SYSDATETIME()
);

-- Reporting table
CREATE TABLE dbo.DailyPolicyReport (
    ReportDate    DATE,
    PolicyNumber  VARCHAR(20),
    TotalAmount   DECIMAL(18,2),
    LoadTimestamp DATETIME2 DEFAULT SYSDATETIME()
);