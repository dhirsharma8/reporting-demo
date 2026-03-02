-- Insert sample transactions
INSERT INTO dbo.Transactions (PolicyNumber, TransactionType, Amount, TransactionDate)
SELECT
    CONCAT('POL', ABS(CHECKSUM(NEWID())) % 1000),
    CASE ABS(CHECKSUM(NEWID())) % 3
        WHEN 0 THEN 'ISSUE'
        WHEN 1 THEN 'ENDORSE'
        ELSE 'CANCEL'
    END,
    ABS(CHECKSUM(NEWID())) % 5000 + 1000,
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 365, GETDATE())
FROM sys.all_objects a
CROSS JOIN sys.all_objects b;