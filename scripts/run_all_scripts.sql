SET ECHO ON;
SET FEEDBACK ON;
SET SERVEROUTPUT ON;
SET PAGESIZE 50;
SET LINESIZE 120;

-- Display header information
SELECT '=========================================' AS Header FROM DUAL;
SELECT 'BUS TRANSPORT ENQUIRY SYSTEM SETUP' AS Header FROM DUAL;
SELECT '=========================================' AS Header FROM DUAL;
SELECT 'Starting complete database setup...' AS Status FROM DUAL;
SELECT SYSDATE AS Start_Time FROM DUAL;
SELECT '=========================================' AS Header FROM DUAL;

-- ===============================================
-- STEP 1: CREATE TABLES
-- ===============================================

PROMPT 
PROMPT ========================================
PROMPT STEP 1: CREATING DATABASE TABLES
PROMPT ========================================

-- Create all tables with constraints
@@01_create_tables.sql

-- Verify table creation
SELECT 'Tables created successfully. Current table count:' AS Status FROM DUAL;
SELECT COUNT(*) AS Table_Count FROM user_tables;

-- ===============================================
-- STEP 2: INSERT SAMPLE DATA
-- ===============================================

PROMPT 
PROMPT ========================================
PROMPT STEP 2: INSERTING SAMPLE DATA
PROMPT ========================================

-- Insert all sample data
@@02_insert_sample_data.sql

-- Verify data insertion
SELECT 'Sample data inserted successfully.' AS Status FROM DUAL;
SELECT 'Record counts per table:' AS Status FROM DUAL;

SELECT 'UserTable: ' || COUNT(*) AS Record_Count FROM UserTable
UNION ALL
SELECT 'NonAdmin: ' || COUNT(*) AS Record_Count FROM NonAdmin
UNION ALL
SELECT 'Admin: ' || COUNT(*) AS Record_Count FROM Admin
UNION ALL
SELECT 'BusInfo: ' || COUNT(*) AS Record_Count FROM BusInfo
UNION ALL
SELECT 'RouteDetails: ' || COUNT(*) AS Record_Count FROM RouteDetails
UNION ALL
SELECT 'Ticket: ' || COUNT(*) AS Record_Count FROM Ticket;

-- ===============================================
-- STEP 3: CREATE TRIGGERS AND PROCEDURES
-- ===============================================

PROMPT 
PROMPT ========================================
PROMPT STEP 3: CREATING TRIGGERS AND PROCEDURES
PROMPT ========================================

-- Create all triggers and procedures
@@03_triggers_and_procedures.sql

-- Verify creation
SELECT 'Triggers and procedures created successfully.' AS Status FROM DUAL;
SELECT 'Current object counts:' AS Status FROM DUAL;

SELECT object_type, COUNT(*) AS object_count
FROM user_objects
WHERE object_type IN ('TRIGGER', 'PROCEDURE')
GROUP BY object_type;

-- ===============================================
-- STEP 4: RUN SAMPLE QUERIES AND TESTS
-- ===============================================

PROMPT 
PROMPT ========================================
PROMPT STEP 4: RUNNING SAMPLE QUERIES AND TESTS
PROMPT ========================================

-- Execute sample queries
@@04_sample_queries.sql

-- ===============================================
-- SETUP COMPLETION AND VERIFICATION
-- ===============================================

PROMPT 
PROMPT ========================================
PROMPT SETUP COMPLETION AND VERIFICATION
PROMPT ========================================

-- Final verification queries
SELECT 'SETUP VERIFICATION REPORT' AS Report_Section FROM DUAL;
SELECT '=========================' AS Report_Section FROM DUAL;

-- Table verification
SELECT 'Total Tables Created: ' || COUNT(*) AS Verification 
FROM user_tables 
WHERE table_name IN (
    'USERTABLE', 'NONADMIN', 'ADMIN', 'AGENCYDETAILS', 
    'BUSINFO', 'ROUTEDETAILS', 'BUSSCHEDULE', 'TIMEFORTRAVEL',
    'BUSSTOPS', 'DRIVERDETAILS', 'TICKET', 'SEATSBOOKED',
    'SEATINFO', 'PASSENGER', 'THROUGH'
);

-- Constraint verification
SELECT 'Total Constraints: ' || COUNT(*) AS Verification 
FROM user_constraints 
WHERE constraint_type IN ('P', 'R', 'C', 'U');

-- Trigger verification
SELECT 'Total Triggers: ' || COUNT(*) AS Verification 
FROM user_triggers;

-- Procedure verification
SELECT 'Total Procedures: ' || COUNT(*) AS Verification 
FROM user_objects 
WHERE object_type = 'PROCEDURE';

-- Sample data verification
SELECT 'Sample Users: ' || COUNT(*) AS Verification FROM UserTable;
SELECT 'Sample Buses: ' || COUNT(*) AS Verification FROM BusInfo;
SELECT 'Sample Routes: ' || COUNT(*) AS Verification FROM RouteDetails;
SELECT 'Sample Tickets: ' || COUNT(*) AS Verification FROM Ticket;

-- Check for any invalid objects
SELECT 'Invalid Objects: ' || COUNT(*) AS Verification 
FROM user_objects 
WHERE status = 'INVALID';

-- ===============================================
-- QUICK FUNCTIONALITY TEST
-- ===============================================

PROMPT 
PROMPT ========================================
PROMPT QUICK FUNCTIONALITY TEST
PROMPT ========================================

-- Test a simple query
SELECT 'Testing basic query functionality...' AS Test FROM DUAL;
SELECT COUNT(*) AS Total_Bus_Schedules FROM BusSchedule;

-- Test a join query
SELECT 'Testing join query functionality...' AS Test FROM DUAL;
SELECT COUNT(*) AS Bus_Route_Combinations 
FROM BusInfo bi
JOIN BusSchedule bs ON bi.BusRegnNo = bs.BusRegnNo
JOIN RouteDetails rd ON bs.RouteID = rd.RouteID;

-- Test procedure call
SELECT 'Testing procedure functionality...' AS Test FROM DUAL;
CALL totalrevenue();

-- ===============================================
-- SUCCESS MESSAGE
-- ===============================================

PROMPT 
PROMPT ========================================
PROMPT SETUP COMPLETED SUCCESSFULLY!
PROMPT ========================================

SELECT 'Bus Transport Enquiry System has been set up successfully!' AS Message FROM DUAL;
SELECT 'All tables, data, triggers, and procedures are ready.' AS Message FROM DUAL;
SELECT 'You can now start using the system.' AS Message FROM DUAL;
SELECT SYSDATE AS Completion_Time FROM DUAL;

SELECT '=========================================' AS Footer FROM DUAL;
SELECT 'SYSTEM READY FOR USE' AS Footer FROM DUAL;
SELECT '=========================================' AS Footer FROM DUAL;

-- Optional: Display quick start commands
PROMPT 
PROMPT Quick Start Commands:
PROMPT ---------------------
PROMPT -- Check agency revenue: CALL totalrevenue();
PROMPT -- Check seat availability: CALL check_seat_availability('BUS1234');
PROMPT -- View route schedule: CALL get_route_schedule(1);
PROMPT -- View all buses: SELECT * FROM BusInfo;
PROMPT -- View all routes: SELECT * FROM RouteDetails;

-- Commit all changes
COMMIT;