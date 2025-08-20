CREATE OR REPLACE TRIGGER at_least_one_trips 
BEFORE UPDATE ON through
FOR EACH ROW
DECLARE
    trip_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO trip_count
    FROM through
    WHERE BusRegnNo = :NEW.BusRegnNo;
    
    IF trip_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20001, 'At least one trip must exist for the given bus registration number.');
    END IF;
END;
/

-- Trigger: Automatically calculate travel time and end time
CREATE OR REPLACE TRIGGER TimeTravel 
AFTER INSERT ON BusSchedule
FOR EACH ROW
BEGIN
    IF(:new.TravelTime + :new.StartTime > 24.00) THEN
        INSERT INTO TimeForTravel(TravelTime, StartTime, EndTime) 
        VALUES(:new.TravelTime, :new.StartTime, :new.TravelTime + :new.StartTime - 24);
    ELSE
        INSERT INTO TimeForTravel(TravelTime, StartTime, EndTime) 
        VALUES(:new.TravelTime, :new.StartTime, :new.TravelTime + :new.StartTime);
    END IF;
END;
/

-- ===============================================
-- PROCEDURES
-- ===============================================

-- Procedure: Calculate total revenue for each agency
CREATE OR REPLACE PROCEDURE totalrevenue
AS
    CURSOR cur IS
        SELECT AgencyName, SUM(fare) AS AGENCYNAMESUM 
        FROM BusInfo
        NATURAL JOIN BusSchedule
        GROUP BY AgencyName;
    
    v_agencyname BusInfo.AgencyName%TYPE;
    v_agencysum BusSchedule.Fare%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=================================');
    DBMS_OUTPUT.PUT_LINE('    AGENCY REVENUE REPORT       ');
    DBMS_OUTPUT.PUT_LINE('=================================');
    
    OPEN cur;
    LOOP
        FETCH cur INTO v_agencyname, v_agencysum;
        EXIT WHEN cur%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE(v_agencyname || ': Rs. ' || v_agencysum);
    END LOOP;
    CLOSE cur;
    
    DBMS_OUTPUT.PUT_LINE('=================================');
END;
/

-- Procedure: Get bus schedule for a specific route
CREATE OR REPLACE PROCEDURE get_route_schedule(p_route_id IN NUMBER)
AS
    CURSOR schedule_cur IS
        SELECT bs.BusRegnNo, bs.StartTime, bs.Fare, bs.TravelTime,
               bi.TotalSeats, bi.AC, rd.RouteName, rd.Source, rd.Destination
        FROM BusSchedule bs
        JOIN BusInfo bi ON bs.BusRegnNo = bi.BusRegnNo
        JOIN RouteDetails rd ON bs.RouteID = rd.RouteID
        WHERE bs.RouteID = p_route_id
        ORDER BY bs.StartTime;
    
    schedule_rec schedule_cur%ROWTYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('=================================');
    DBMS_OUTPUT.PUT_LINE('   BUS SCHEDULE FOR ROUTE ' || p_route_id);
    DBMS_OUTPUT.PUT_LINE('=================================');
    
    OPEN schedule_cur;
    LOOP
        FETCH schedule_cur INTO schedule_rec;
        EXIT WHEN schedule_cur%NOTFOUND;
        
        DBMS_OUTPUT.PUT_LINE('Bus: ' || schedule_rec.BusRegnNo);
        DBMS_OUTPUT.PUT_LINE('Route: ' || schedule_rec.RouteName);
        DBMS_OUTPUT.PUT_LINE('From: ' || schedule_rec.Source || ' To: ' || schedule_rec.Destination);
        DBMS_OUTPUT.PUT_LINE('Start Time: ' || schedule_rec.StartTime);
        DBMS_OUTPUT.PUT_LINE('Travel Time: ' || schedule_rec.TravelTime || ' hours');
        DBMS_OUTPUT.PUT_LINE('Fare: Rs. ' || schedule_rec.Fare);
        DBMS_OUTPUT.PUT_LINE('Total Seats: ' || schedule_rec.TotalSeats);
        DBMS_OUTPUT.PUT_LINE('AC: ' || CASE WHEN schedule_rec.AC = 1 THEN 'Yes' ELSE 'No' END);
        DBMS_OUTPUT.PUT_LINE('---------------------------------');
    END LOOP;
    CLOSE schedule_cur;
END;
/

-- Procedure: Check seat availability for a specific bus
CREATE OR REPLACE PROCEDURE check_seat_availability(p_bus_regno IN VARCHAR2)
AS
    v_total_seats NUMBER;
    v_reserved_seats NUMBER;
    v_available_seats NUMBER;
    v_agency_name VARCHAR2(35);
BEGIN
    SELECT bi.TotalSeats, bi.AgencyName, 
           NVL(bs.ReservedSeats, 0)
    INTO v_total_seats, v_agency_name, v_reserved_seats
    FROM BusInfo bi
    LEFT JOIN BusSchedule bs ON bi.BusRegnNo = bs.BusRegnNo
    WHERE bi.BusRegnNo = p_bus_regno
    AND ROWNUM = 1;
    
    v_available_seats := v_total_seats - v_reserved_seats;
    
    DBMS_OUTPUT.PUT_LINE('=================================');
    DBMS_OUTPUT.PUT_LINE('   SEAT AVAILABILITY REPORT     ');
    DBMS_OUTPUT.PUT_LINE('=================================');
    DBMS_OUTPUT.PUT_LINE('Bus Registration: ' || p_bus_regno);
    DBMS_OUTPUT.PUT_LINE('Agency: ' || v_agency_name);
    DBMS_OUTPUT.PUT_LINE('Total Seats: ' || v_total_seats);
    DBMS_OUTPUT.PUT_LINE('Reserved Seats: ' || v_reserved_seats);
    DBMS_OUTPUT.PUT_LINE('Available Seats: ' || v_available_seats);
    DBMS_OUTPUT.PUT_LINE('=================================');
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Bus registration number not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- Procedure: Get passenger details for a specific ticket
CREATE OR REPLACE PROCEDURE get_passenger_details(p_ticket_pnr IN NUMBER)
AS
    CURSOR passenger_cur IS
        SELECT t.TicketPNR, t.BusRegnNo, t.BookingDate, t.TravelDate,
               p.PassengerName, p.PassengeGender, p.Age,
               sb.BookedSeats, bi.AgencyName
        FROM Ticket t
        LEFT JOIN Passenger p ON t.BusRegnNo = p.BusRegnNo
        LEFT JOIN SeatsBooked sb ON t.TicketPNR = sb.TicketPNR
        JOIN BusInfo bi ON t.BusRegnNo = bi.BusRegnNo
        WHERE t.TicketPNR = p_ticket_pnr;
    
    passenger_rec passenger_cur%ROWTYPE;
    seat_list VARCHAR2(200) := '';
BEGIN
    DBMS_OUTPUT.PUT_LINE('=================================');
    DBMS_OUTPUT.PUT_LINE('     PASSENGER DETAILS          ');
    DBMS_OUTPUT.PUT_LINE('=================================');
    
    -- Get basic ticket information
    SELECT TicketPNR, BusRegnNo, BookingDate, TravelDate
    INTO passenger_rec.TicketPNR, passenger_rec.BusRegnNo, 
         passenger_rec.BookingDate, passenger_rec.TravelDate
    FROM Ticket 
    WHERE TicketPNR = p_ticket_pnr;
    
    DBMS_OUTPUT.PUT_LINE('Ticket PNR: ' || passenger_rec.TicketPNR);
    DBMS_OUTPUT.PUT_LINE('Bus Registration: ' || passenger_rec.BusRegnNo);
    DBMS_OUTPUT.PUT_LINE('Booking Date: ' || passenger_rec.BookingDate);
    DBMS_OUTPUT.PUT_LINE('Travel Date: ' || passenger_rec.TravelDate);
    
    -- Get booked seats
    FOR seat_rec IN (SELECT BookedSeats FROM SeatsBooked WHERE TicketPNR = p_ticket_pnr) LOOP
        seat_list := seat_list || seat_rec.BookedSeats || ', ';
    END LOOP;
    
    IF LENGTH(seat_list) > 0 THEN
        seat_list := RTRIM(seat_list, ', ');
        DBMS_OUTPUT.PUT_LINE('Booked Seats: ' || seat_list);
    END IF;
    
    DBMS_OUTPUT.PUT_LINE('=================================');
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Ticket PNR not found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

-- Display completion message
SELECT 'All triggers and procedures created successfully!' AS Status FROM DUAL;