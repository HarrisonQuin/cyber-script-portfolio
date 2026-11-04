-- LAB 2 SQLITE INVESTIGATION Harrison Quintin


-- Questions 1-3: Identify accounts and count failed attempts
SELECT 
    username, 
    COUNT(*) AS failed_attempts  -- Counts total 'Failed' rows per account and renames the column
FROM 
    login_events                -- Inside the login_events table
WHERE 
    result = 'Failed'           -- If it is a fail
GROUP BY 
    username                    -- Grabs them by username
ORDER BY 
    failed_attempts DESC;       -- Sorts output from highest number of failures to lowest


-- Question 4: Are the failed attempts concentrated around particular times, source IP addresses, or devices?
SELECT 
    username, 
    login_time, 
    source_ip, 
    device_name
FROM 
    login_events
WHERE 
    result = 'Failed'           -- Filters to view only failed event details
ORDER BY 
    username, 
    login_time;                 -- Sorts records alphabetically by user and then chronologically by time
                                -- to spot patterns like rapid repeated attempts or shared IP addresses



-- TGrabs data with the following informartion: username, login_time, source_ip, device_name, result. from the login_events table
SELECT 
    username, 
    login_time, 
    source_ip, 
    device_name, 
    result
FROM 
    login_events
WHERE 
    username IN (               -- Finds all usernames that have at least one failed login
        SELECT username 
        FROM login_events 
        WHERE result = 'Failed'
    )
ORDER BY 
    username, 
    login_time;                 -- Displays full chronological login history (both Success & Failed)
                                -- for flagged accounts to check for failures followed by a success