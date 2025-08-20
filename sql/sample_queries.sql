-- Enable DBMS_OUTPUT for procedure results
SET SERVEROUTPUT ON;

-- ===============================================
-- BASIC QUERIES
-- ===============================================

-- Query 1: Display all users and their types
SELECT 'Query 1: All Users and Their Types' AS Query_Description FROM DUAL;
SELECT ID, Name, Email, Usertype 
FROM UserTable
ORDER BY Usertype, Name;

-- Query 2: Display all bus information with agency details
SELECT 'Query 2: Bus Information with Agency Details' AS Query_Description FROM DUAL;
SELECT bi.BusRegnNo, bi.AgencyName, bi.TotalSeats, 
       CASE WHEN bi.AC = 1 THEN 'AC' ELSE 'Non-AC' END AS AC_Type,
       bi.LocationName, a.AgencyOffice
FROM BusInfo bi
JOIN Admin a ON bi.AgencyName = a.AgencyName
ORDER BY bi.AgencyName, bi.BusRegnNo;

-- Query 3: Display all routes with distance information
SELECT 'Query 3: All Routes with Distance Information' AS Query_Description FROM DUAL;
SELECT RouteID, RouteName, Source, Destination, AproxDistance
FROM RouteDetails
ORDER BY AproxDistance DESC;

-- ===============================================
-- INTERMEDIATE QUERIES
-- ===============================================

-- Query 4: Find buses for specific routes
SELECT 'Query 4: Buses for Bangalore to Chennai Route' AS Query_Description FROM DUAL;
SELECT DISTINCT bi.BusRegnNo, bi.AgencyName, bs.StartTime, bs.Fare, bs.TravelTime
FROM BusInfo bi
JOIN BusSchedule bs ON bi.BusRegnNo = bs.BusRegnNo
JOIN RouteDetails rd ON bs.RouteID = rd.RouteID
WHERE rd.Source = 'Bangalore' AND rd.Destination = 'Chennai'
ORDER BY bs.StartTime;

-- Query 5: Calculate available seats for each bus
SELECT 'Query 5: Available Seats for Each Bus' AS Query_Description FROM DUAL;
SELECT bi.BusRegnNo, bi.AgencyName, bi.TotalSeats, 
       NVL(bs.ReservedSeats, 0) AS ReservedSeats,
       (bi.TotalSeats - NVL(bs.ReservedSeats, 0)) AS AvailableSeats
FROM BusInfo bi
LEFT JOIN BusSchedule bs ON bi.BusRegnNo = bs.BusRegnNo
ORDER BY AvailableSeats DESC;

-- Query 6: Revenue by agency
SELECT 'Query 6: Revenue by Agency' AS Query_Description FROM DUAL;
SELECT AgencyName, SUM(fare) AS TotalRevenue
FROM BusInfo 
NATURAL JOIN BusSchedule
GROUP BY AgencyName
ORDER BY TotalRevenue DESC;

-- ===============================================
-- ADVANCED QUERIES
-- ===============================================

-- Query 7: Comprehensive bus schedule with route information
SELECT 'Query 7: Comprehensive Bus Schedule' AS Query_Description FROM DUAL;
SELECT bs.BusRegnNo, rd.RouteName, rd.Source, rd.Destination,
       bs.StartTime, bs.TravelTime, bs.Fare,
       bi.TotalSeats, bi.AC, bi.AgencyName
FROM BusSchedule bs
JOIN RouteDetails rd ON bs.RouteID = rd.RouteID
JOIN BusInfo bi ON bs.BusRegnNo = bi.BusRegnNo
ORDER BY rd.Source, rd.Destination, bs.StartTime;

-- Query 8: Passenger booking details
SELECT 'Query 8: Passenger Booking Details' AS Query_Description FROM DUAL;
SELECT t.TicketPNR, t.BusRegnNo, t.BookingDate, t.TravelDate,
       bi.AgencyName, rd.Source, rd.Destination,
       COUNT(sb.BookedSeats) AS SeatsBooked
FROM Ticket t
JOIN BusInfo bi ON t.BusRegnNo = bi.BusRegnNo
LEFT JOIN SeatsBooked sb ON t.TicketPNR = sb.TicketPNR
LEFT JOIN Through th ON t.TicketPNR = th.TicketPNR
LEFT JOIN RouteDetails rd ON th.RouteID = rd.RouteID
GROUP BY t.TicketPNR, t.BusRegnNo, t.BookingDate, t.TravelDate,
         bi.AgencyName, rd.Source, rd.Destination
ORDER BY t.BookingDate DESC;

-- Query 9: Driver assignments and bus details
SELECT 'Query 9: Driver Assignments and Bus Details' AS Query_Description FROM DUAL;
SELECT dd.DriverName, dd.Age, dd.DriverPhone,
       bi.BusRegnNo, bi.AgencyName,
       rd.RouteName, rd.Source, rd.Destination
FROM DriverDetails dd
JOIN Through th ON dd.DriverID = th.DriverID
JOIN BusInfo bi ON th.BusRegnNo = bi.BusRegnNo
JOIN RouteDetails rd ON th.RouteID = rd.RouteID
ORDER BY dd.DriverName;

-- Query 10: Bus stops for each route
SELECT 'Query 10: Bus Stops for Each Route' AS Query_Description FROM DUAL;
SELECT rd.RouteName, rd.Source, rd.Destination,
       bs.StopNumber, bs.IntermediateStops
FROM RouteDetails rd
JOIN BusStops bs ON rd.RouteID = bs.RouteID
ORDER BY rd.RouteID, bs.StopNumber;

-- ===============================================
-- COMPLEX ANALYTICAL QUERIES
-- ===============================================

-- Query 11: Peak travel times analysis
SELECT 'Query 11: Peak Travel Times Analysis' AS Query_Description FROM DUAL;
SELECT 
    CASE 
        WHEN StartTime BETWEEN 6 AND 12 THEN 'Morning (6-12)'
        WHEN StartTime BETWEEN 12 AND 18 THEN 'Afternoon (12-18)'
        WHEN StartTime BETWEEN 18 AND 24 THEN 'Evening (18-24)'
        ELSE 'Night/Early Morning'
    END AS TimeSlot,
    COUNT(*) AS NumberOfBuses,
    AVG(Fare) AS AverageFare,
    SUM(ReservedSeats) AS TotalReservedSeats
FROM BusSchedule
GROUP BY 
    CASE 
        WHEN StartTime BETWEEN 6 AND 12 THEN 'Morning (6-12)'
        WHEN StartTime BETWEEN 12 AND 18 THEN 'Afternoon (12-18)'
        WHEN StartTime BETWEEN 18 AND 24 THEN 'Evening (18-24)'
        ELSE 'Night/Early Morning'
    END
ORDER BY NumberOfBuses DESC;

-- Query 12: Route profitability analysis
SELECT 'Query 12: Route Profitability Analysis' AS Query_Description FROM DUAL;
SELECT rd.RouteName, rd.Source, rd.Destination,
       COUNT(DISTINCT bs.BusRegnNo) AS NumberOfBuses,
       AVG(bs.Fare) AS AverageFare,
       SUM(bs.ReservedSeats) AS TotalBookings,
       AVG(bi.TotalSeats) AS AverageCapacity,
       ROUND((SUM(bs.ReservedSeats) / SUM(bi.TotalSeats)) * 100, 2) AS OccupancyRate
FROM RouteDetails rd
JOIN BusSchedule bs ON rd.RouteID = bs.RouteID
JOIN BusInfo bi ON bs.BusRegnNo = bi.BusRegnNo
GROUP BY rd.RouteName, rd.Source, rd.Destination
ORDER BY OccupancyRate DESC;

-- Query 13: Agency performance comparison
SELECT 'Query 13: Agency Performance Comparison' AS Query_Description FROM DUAL;
SELECT bi.AgencyName,
       COUNT(DISTINCT bi.BusRegnNo) AS TotalBuses,
       COUNT(DISTINCT bs.RouteID) AS RoutesServed,
       SUM(bs.Fare) AS TotalRevenue,
       AVG(bs.Fare) AS AverageFare,
       SUM(bs.ReservedSeats) AS TotalBookings,
       ROUND(AVG(bi.TotalSeats), 2) AS AverageCapacity
FROM BusInfo bi
LEFT JOIN BusSchedule bs ON bi.BusRegnNo = bs.BusRegnNo
GROUP BY bi.AgencyName
ORDER BY TotalRevenue DESC;

-- Query 14: Long distance vs short distance routes
SELECT 'Query 14: Long Distance vs Short Distance Routes' AS Query_Description FROM DUAL;
SELECT 
    CASE 
        WHEN AproxDistance >= 600 THEN 'Long Distance (600+ km)'
        WHEN AproxDistance >= 300 THEN 'Medium Distance (300-599 km)'
        ELSE 'Short Distance (<300 km)'
    END AS DistanceCategory,
    COUNT(*) AS NumberOfRoutes,
    AVG(AproxDistance) AS AverageDistance,
    MIN(AproxDistance) AS MinDistance,
    MAX(AproxDistance) AS MaxDistance
FROM RouteDetails
GROUP BY 
    CASE 
        WHEN AproxDistance >= 600 THEN 'Long Distance (600+ km)'
        WHEN AproxDistance >= 300 THEN 'Medium Distance (300-599 km)'
        ELSE 'Short Distance (<300 km)'
    END
ORDER BY AverageDistance DESC;

-- ===============================================
-- COMPREHENSIVE REPORT QUERY
-- ===============================================

-- Query 15: Complete system overview
SELECT 'Query 15: Complete System Overview' AS Query_Description FROM DUAL;
SELECT ut.ID, ut.Name, ut.Email, ut.Usertype,
       CASE WHEN a.AgencyName IS NOT NULL THEN a.AgencyName ELSE 'N/A' END AS AgencyName,
       CASE WHEN na.Phone IS NOT NULL THEN TO_CHAR(na.Phone) ELSE 'N/A' END AS Phone,
       CASE WHEN bi.BusRegnNo IS NOT NULL THEN bi.BusRegnNo ELSE 'N/A' END AS BusRegnNo,
       CASE WHEN bs.RouteID IS NOT NULL THEN TO_CHAR(bs.RouteID) ELSE 'N/A' END AS RouteID,
       CASE WHEN rd.RouteName IS NOT NULL THEN rd.RouteName ELSE 'N/A' END AS RouteName
FROM UserTable ut
LEFT JOIN NonAdmin na ON ut.ID = na.ID
LEFT JOIN Admin a ON ut.ID = a.ID
LEFT JOIN BusInfo bi ON a.AgencyName = bi.AgencyName
LEFT JOIN BusSchedule bs ON bi.BusRegnNo = bs.BusRegnNo
LEFT JOIN RouteDetails rd ON bs.RouteID = rd.RouteID
ORDER BY ut.Usertype, ut.Name;

-- ===============================================
-- PROCEDURE CALLS
-- ===============================================

-- Call procedure to show total revenue
SELECT 'Calling totalrevenue procedure:' AS Procedure_Call FROM DUAL;
CALL totalrevenue();

-- Call procedure to show route schedule for route 1
SELECT 'Calling get_route_schedule procedure for Route 1:' AS Procedure_Call FROM DUAL;
CALL get_route_schedule(1);

-- Call procedure to check seat availability for BUS1234
SELECT 'Calling check_seat_availability procedure for BUS1234:' AS Procedure_Call FROM DUAL;
CALL check_seat_availability('BUS1234');

-- Call procedure to get passenger details for ticket 1006
SELECT 'Calling get_passenger_details procedure for Ticket 1006:' AS Procedure_Call FROM DUAL;
CALL get_passenger_details(1006);

-- ===============================================
-- DATA VALIDATION QUERIES
-- ===============================================

-- Query 16: Check data integrity
SELECT 'Query 16: Data Integrity Checks' AS Query_Description FROM DUAL;

-- Check for orphaned records
SELECT 'Checking for orphaned Admin records:' AS Check_Type FROM DUAL;
SELECT COUNT(*) AS OrphanedAdminRecords
FROM Admin a
WHERE NOT EXISTS (SELECT 1 FROM UserTable ut WHERE ut.ID = a.ID);

SELECT 'Checking for orphaned NonAdmin records:' AS Check_Type FROM DUAL;
SELECT COUNT(*) AS OrphanedNonAdminRecords
FROM NonAdmin na
WHERE NOT EXISTS (SELECT 1 FROM UserTable ut WHERE ut.ID = na.ID);

-- Check for buses without schedules
SELECT 'Checking for buses without schedules:' AS Check_Type FROM DUAL;
SELECT bi.BusRegnNo, bi.AgencyName
FROM BusInfo bi
WHERE NOT EXISTS (SELECT 1 FROM BusSchedule bs WHERE bs.BusRegnNo = bi.BusRegnNo);

-- ===============================================
-- PERFORMANCE STATISTICS
-- ===============================================

-- Query 17: System statistics
SELECT 'Query 17: System Statistics' AS Query_Description FROM DUAL;
SELECT 'Total Users' AS Metric, COUNT(*) AS Count FROM UserTable
UNION ALL
SELECT 'Total Agencies' AS Metric, COUNT(*) AS Count FROM Admin
UNION ALL
SELECT 'Total Buses' AS Metric, COUNT(*) AS Count FROM BusInfo
UNION ALL
SELECT 'Total Routes' AS Metric, COUNT(*) AS Count FROM RouteDetails
UNION ALL
SELECT 'Total Tickets' AS Metric, COUNT(*) AS Count FROM Ticket
UNION ALL
SELECT 'Total Drivers' AS Metric, COUNT(*) AS Count FROM DriverDetails;

-- Display completion message
SELECT 'All sample queries executed successfully!' AS Status FROM DUAL;