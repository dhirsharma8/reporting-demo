CREATE OR ALTER PROCEDURE dbo.sp_GenerateDailyReport
    @ReportDate DATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Avoid deadlocks
    SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

    INSERT INTO dbo.DailyPolicyReport (ReportDate, PolicyNumber, TotalAmount)
    SELECT
        @ReportDate,
        PolicyNumber,
        SUM(Amount)
    FROM dbo.Transactions WITH (NOLOCK)
    WHERE CAST(TransactionDate AS DATE) = @ReportDate
    GROUP BY PolicyNumber;

    -- Simulate long-running process
    WAITFOR DELAY '00:01:00';
END;
GO