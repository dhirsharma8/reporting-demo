-- Find running queries
SELECT
    r.session_id,
    r.status,
    r.start_time,
    r.wait_type,
    t.text
FROM sys.dm_exec_requests r
CROSS APPLY sys.dm_exec_sql_text(r.sql_handle) t;

-- Kill query (replace session_id)
-- KILL <session_id>;