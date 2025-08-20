SET ECHO ON;
SET FEEDBACK ON;

-- Display warning message
SELECT '================================================' AS Warning FROM DUAL;
SELECT 'WARNING: This script will drop all tables and data!' AS Warning FROM DUAL;
SELECT 'Press Ctrl+C to cancel if this is not intended.' AS Warning FROM DUAL;
SELECT '================================================' AS Warning FROM DUAL;

-- Pause for 5 seconds (Oracle-specific)
-- EXEC DBMS_LOCK.SLEEP(5);

-- ===============================================
-- DROP TRIGGERS FIRST
-- ===============================================

PROMPT Dropping triggers...

DROP TRIGGER at_least_one_trips;
DROP TRIGGER TimeTravel;

-- ===============================================
-- DROP PROCEDURES
-- ===============================================

PROMPT Dropping procedures...

DROP PROCEDURE totalrevenue;
DROP PROCEDURE get_route_schedule;
DROP PROCEDURE check_seat_availability;
DROP PROCEDURE get_passenger_details;

-- ===============================================
-- DROP TABLES IN REVERSE DEPENDENCY ORDER
-- ===============================================

PROMPT Dropping tables in dependency order...

-- Drop child tables first (tables with foreign keys)
DROP TABLE Through;
DROP TABLE Passenger;
DROP TABLE SeatInfo;
DROP TABLE SeatsBooked;
DROP TABLE Ticket;
DROP TABLE BusStops;
DROP TABLE BusSchedule;
DROP TABLE TimeForTravel;
DROP TABLE DriverDetails;
DROP TABLE BusInfo;
DROP TABLE RouteDetails;
DROP TABLE Admin;
DROP TABLE NonAdmin;
DROP TABLE AgencyDetails;

-- Drop parent table last
DROP TABLE UserTable;

-- ===============================================
-- VERIFY CLEANUP
-- ===============================================

PROMPT Verifying cleanup...

-- Check if any tables still exist
SELECT 'Remaining tables:' AS Status FROM DUAL;
SELECT table_name 
FROM user_tables 
WHERE table_name IN (
    'USERTABLE', 'NONADMIN', 'ADMIN', 'AGENCYDETAILS', 
    'BUSINFO', 'ROUTEDETAILS', 'BUSSCHEDULE', 'TIMEFORTRAVEL',
    'BUSSTOPS', 'DRIVERDETAILS', 'TICKET', 'SEATSBOOKED',
    'SEATINFO', 'PASSENGER', 'THROUGH'
);

-- Check if any triggers still exist
SELECT 'Remaining triggers:' AS Status FROM DUAL;
SELECT trigger_name 
FROM user_triggers 
WHERE trigger_name IN ('AT_LEAST_ONE_TRIPS', 'TIMETRAVEL');

-- Check if any procedures still exist
SELECT 'Remaining procedures:' AS Status FROM DUAL;
SELECT object_name 
FROM user_objects 
WHERE object_type = 'PROCEDURE' 
AND object_name IN ('TOTALREVENUE', 'GET_ROUTE_SCHEDULE', 'CHECK_SEAT_AVAILABILITY', 'GET_PASSENGER_DETAILS');

-- ===============================================
-- CLEANUP CONFIRMATION
-- ===============================================

-- Display completion message
SELECT '================================================' AS Message FROM DUAL;
SELECT 'Database cleanup completed successfully!' AS Message FROM DUAL;
SELECT 'All tables, triggers, and procedures have been dropped.' AS Message FROM DUAL;
SELECT '================================================' AS Message FROM DUAL;

-- Optional: Show current user's objects count
SELECT 'Current objects in schema:' AS Status FROM DUAL;
SELECT object_type, COUNT(*) AS object_count
FROM user_objects
GROUP BY object_type
ORDER BY object_type;

COMMIT;