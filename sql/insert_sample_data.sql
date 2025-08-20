INSERT INTO UserTable (ID, Email, Name, Password, Usertype)
VALUES (1, 'johndoe@example.com', 'John Doe', 'mypassword', 'Admin');

INSERT INTO UserTable (ID, Email, Name, Password, Usertype)
VALUES (2, 'janesmith@example.com', 'Jane Smith', 'myotherpassword', 'Non-Admin');

INSERT INTO UserTable (ID, Email, Name, Password, Usertype)
VALUES (3, 'bobross@example.com', 'Bob Ross', 'happylittletree', 'Non-Admin');

INSERT INTO UserTable (ID, Email, Name, Password, Usertype)
VALUES (4, 'foo@example.com', 'Foo Bar', 'foobar', 'Admin');

-- Insert data into NonAdmin
INSERT INTO NonAdmin (ID, Gender, Phone, Address) 
VALUES (2, 'Female', 1234567890, '123 Main St');

INSERT INTO NonAdmin (ID, Gender, Phone, Address) 
VALUES (3, 'Male', 9876543210, '456 Elm St');

INSERT INTO NonAdmin (ID, Gender, Phone, Address) 
VALUES (4, 'Male', 5555555555, '789 Oak St');

INSERT INTO NonAdmin (ID, Gender, Phone, Address) 
VALUES (1, 'Female', 1111111111, '999 Maple St');

-- Insert data into AgencyDetails
INSERT INTO AgencyDetails (AgencyName, AgencyAddress) 
VALUES ('ABC Travels', '123 Main Street');

INSERT INTO AgencyDetails (AgencyName, AgencyAddress) 
VALUES('XYZ Bus Lines', '456 Elm Street');

INSERT INTO AgencyDetails (AgencyName, AgencyAddress)
VALUES ('MNO Tours', '789 Oak Street');

INSERT INTO AgencyDetails (AgencyName, AgencyAddress) 
VALUES ('PQR Transport', '1011 Maple Street');

-- Insert data into Admin
INSERT INTO Admin (ID, AgencyName, AgencyPhone, AgencyOffice) 
VALUES (1, 'ABC Bus Company', '5555555555', '123 Main St');

INSERT INTO Admin (ID, AgencyName, AgencyPhone, AgencyOffice) 
VALUES (2, 'XYZ Bus Company', '5555555565', '789 Elm St');

-- Insert data into BusInfo
INSERT INTO BusInfo (BusRegnNo, AgencyName, TotalSeats, AC, LocationName, Latitude, Longitude)
VALUES ('BUS1234', 'ABC Bus Company', 50, 1, 'New York City', 40.7128, -74.0060);

INSERT INTO BusInfo (BusRegnNo, AgencyName, TotalSeats, AC, LocationName, Latitude, Longitude)
VALUES ('BUS5678', 'ABC Bus Company', 40, 0, 'Boston', 42.3601, -71.0589);

INSERT INTO BusInfo (BusRegnNo, AgencyName, TotalSeats, AC, LocationName, Latitude, Longitude)
VALUES ('BUS91011', 'XYZ Bus Company', 30, 1, 'Chicago', 41.8781, -87.6298);

INSERT INTO BusInfo (BusRegnNo, AgencyName, TotalSeats, AC, LocationName, Latitude, Longitude)
VALUES ('BUS121314', 'XYZ Bus Company', 60, 0, 'Los Angeles', 34.0522, -118.2437);

-- Insert data into RouteDetails
INSERT INTO RouteDetails VALUES(4,'BGL-CNI','Bangalore','Chennai',500);
INSERT INTO RouteDetails VALUES(3,'CNI-BGL','Chennai','Bangalore',500);
INSERT INTO RouteDetails VALUES(2,'BGL-TRR','Bangalore','Tirupur',700);
INSERT INTO RouteDetails VALUES(1,'TRR-BGL','Tirupur','Bangalore',700);

-- Insert data into BusSchedule
INSERT INTO BusSchedule (BusRegnNo, RouteID, StartTime, Fare, ReservedSeats, TravelTime)
VALUES ('BUS5678', 2, 18.00, 700, 15, 7);

INSERT INTO BusSchedule (BusRegnNo, RouteID, StartTime, Fare, ReservedSeats, TravelTime)
VALUES ('BUS91011', 3, 10.30, 900, 10, 9);

INSERT INTO BusSchedule (BusRegnNo, RouteID, StartTime, Fare, ReservedSeats, TravelTime)
VALUES ('BUS121314', 4, 23.15, 1100, 20, 12);

-- Insert data into TimeForTravel
INSERT INTO TimeForTravel (TravelTime, StartTime, EndTime) VALUES (8.5, 6.0, 14.5);
INSERT INTO TimeForTravel (TravelTime, StartTime, EndTime) VALUES (7.0, 8.0, 15.0);
INSERT INTO TimeForTravel (TravelTime, StartTime, EndTime) VALUES (9.5, 10.0, 19.5);
INSERT INTO TimeForTravel (TravelTime, StartTime, EndTime) VALUES (12.0, 12.0, 23.0);
INSERT INTO TimeForTravel VALUES('12','17.30','05.30');
INSERT INTO TimeForTravel VALUES('15','19.00','10.00');
INSERT INTO TimeForTravel VALUES('14','19.45','9.45');
INSERT INTO TimeForTravel VALUES('15','19.15','10.15');
INSERT INTO TimeForTravel VALUES('17','19.00','12.00');
INSERT INTO TimeForTravel VALUES('15','20.00','11.00');

-- Insert data into BusStops
INSERT INTO BusStops VALUES (1, 'Stop1', 1);
INSERT INTO BusStops VALUES (1, 'Stop2', 2);
INSERT INTO BusStops VALUES (2, 'Stop3', 1);
INSERT INTO BusStops VALUES (2, 'Stop4', 2);
INSERT INTO BusStops VALUES('4','Chennai','7');

-- Insert data into DriverDetails
INSERT INTO DriverDetails(DriverID,DriverName,DriverPhone,Age) 
VALUES (1, 'John Doe', 1234567890, 35);

INSERT INTO DriverDetails (DriverID,DriverName,DriverPhone,Age) 
VALUES (2, 'Jane Smith', 0987654321, 28);

INSERT INTO DriverDetails (DriverID,DriverName,DriverPhone,Age) 
VALUES (3, 'Robert Lee', 5551234567, 42);

INSERT INTO DriverDetails (DriverID,DriverName,DriverPhone,Age) 
VALUES (4, 'Susan Brown', 1112223333, 23);

INSERT INTO DriverDetails VALUES('126', 'Prithvi', '9834534565','29','17-MAY-17');

-- Insert data into Ticket
INSERT INTO Ticket (BusRegnNo, TicketPNR, BookingDate, TravelDate) 
VALUES ('BUS121314', '1006', '25-APR-2023', '30-APR-2023');

INSERT INTO Ticket (BusRegnNo, TicketPNR, BookingDate, TravelDate) 
VALUES ('BUS5678', '1007', '01-MAY-2023', '04-MAY-2023');

INSERT INTO Ticket (BusRegnNo, TicketPNR, BookingDate, TravelDate) 
VALUES ('BUS91011', '1009', '25-APR-2023', '30-APR-2023');

INSERT INTO Ticket (BusRegnNo, TicketPNR, BookingDate, TravelDate) 
VALUES ('BUS121314', '1008', '01-MAY-2023', '04-MAY-2023');

-- Insert data into SeatsBooked
INSERT INTO SeatsBooked VALUES('1006','25');
INSERT INTO SeatsBooked VALUES('1006','26');
INSERT INTO SeatsBooked VALUES('1006','27');
INSERT INTO SeatsBooked VALUES('1007','20');
INSERT INTO SeatsBooked VALUES('1007','21');
INSERT INTO SeatsBooked VALUES('1008','25');
INSERT INTO SeatsBooked VALUES('1009','14');
INSERT INTO SeatsBooked VALUES('1009','15');
INSERT INTO SeatsBooked VALUES('1009','16');
INSERT INTO SeatsBooked VALUES('1009','17');
INSERT INTO SeatsBooked VALUES('1010','1');
INSERT INTO SeatsBooked VALUES('1011','10');
INSERT INTO SeatsBooked VALUES('1011','12');
INSERT INTO SeatsBooked VALUES('1011','19');

-- Insert data into Through
INSERT INTO Through (RouteID, DriverID, BusRegnNo, TicketPNR) 
VALUES (1, 1, 'BUS121314', '1006');

INSERT INTO Through (RouteID, DriverID, BusRegnNo, TicketPNR) 
VALUES (2, 2, 'BUS5678', '1007');

INSERT INTO Through (RouteID, DriverID, BusRegnNo, TicketPNR) 
VALUES (3, 3, 'BUS91011', '1009');

INSERT INTO Through (RouteID, DriverID, BusRegnNo, TicketPNR) 
VALUES (4, 4, 'BUS121314', '1008');

-- Commit all changes
COMMIT;

-- Display completion message
SELECT 'Sample data inserted successfully!' AS Status FROM DUAL;