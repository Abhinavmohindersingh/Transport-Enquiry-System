-- Create UserTable
CREATE TABLE UserTable (
    ID NUMBER,
    Email VARCHAR(40) NOT NULL UNIQUE,
    Name VARCHAR(30),
    Password VARCHAR(15) NOT NULL,
    Usertype VARCHAR(10) NOT NULL,
    PRIMARY KEY (ID)
);

-- Create NonAdmin table
CREATE TABLE NonAdmin (
    ID NUMBER,
    Gender VARCHAR(7),
    Phone NUMERIC(10,0) NOT NULL UNIQUE CONSTRAINT Phone1_chk CHECK (Phone > 999999999),
    Address VARCHAR(100),
    PRIMARY KEY(ID),
    FOREIGN KEY(ID) REFERENCES UserTable(ID)
);

-- Create Admin table
CREATE TABLE Admin (
    ID NUMBER,
    AgencyName VARCHAR(35) NOT NULL,
    AgencyPhone VARCHAR(10) NOT NULL UNIQUE CONSTRAINT Phone2_chk CHECK (AgencyPhone > 999999999),
    AgencyOffice VARCHAR(50),
    PRIMARY KEY(AgencyName),
    FOREIGN KEY(ID) REFERENCES UserTable(ID)
);

-- Create AgencyDetails table
CREATE TABLE AgencyDetails (
    AgencyName VARCHAR(35) NOT NULL,
    AgencyAddress VARCHAR(50) NOT NULL,
    PRIMARY KEY (AgencyName)
);

-- Create BusInfo table
CREATE TABLE BusInfo (
    BusRegnNo VARCHAR(15) NOT NULL,
    AgencyName VARCHAR(35) NOT NULL,
    TotalSeats INTEGER DEFAULT 40,
    AC NUMERIC(1) DEFAULT 0,
    LocationName VARCHAR(20),
    Latitude NUMERIC(17,10),
    Longitude NUMERIC(17,10),
    PRIMARY KEY(BusRegnNo),
    FOREIGN KEY(AgencyName) REFERENCES Admin(AgencyName)
);

-- Create RouteDetails table
CREATE TABLE RouteDetails (
    RouteID INTEGER CONSTRAINT Routeid4_chk CHECK (RouteID > 0),
    RouteName VARCHAR(30) NOT NULL,
    Source VARCHAR(30) NOT NULL,
    Destination VARCHAR(30) NOT NULL,
    AproxDistance NUMERIC(6,2),
    PRIMARY KEY (RouteID)
);

-- Create BusSchedule table
CREATE TABLE BusSchedule (
    BusRegnNo VARCHAR(15) NOT NULL,
    RouteID INTEGER NOT NULL CONSTRAINT Routeid1_chk CHECK (RouteID > 0),
    StartTime NUMERIC(4,2) CONSTRAINT Start_chk1 CHECK (StartTime >= 0 AND StartTime < 2400),
    Fare INTEGER CONSTRAINT Fair_chk CHECK (Fare > 0),
    ReservedSeats INTEGER DEFAULT 0,
    TravelTime NUMERIC(10) CONSTRAINT EstTim1_chk CHECK (TravelTime > 0),
    PRIMARY KEY(RouteID, StartTime),
    FOREIGN KEY(BusRegnNo) REFERENCES BusInfo(BusRegnNo)
);

-- Create TimeForTravel table
CREATE TABLE TimeForTravel (
    TravelTime NUMERIC(10) CONSTRAINT EstTim2_chk CHECK (TravelTime > 0),
    StartTime NUMERIC(4,2) CONSTRAINT Start1_chk CHECK (StartTime >= 0 AND StartTime < 24),
    EndTime NUMERIC(4,2) CONSTRAINT End1_chk CHECK (EndTime >= 0 AND EndTime < 24),
    PRIMARY KEY(TravelTime, StartTime)
);

-- Create BusStops table
CREATE TABLE BusStops (
    RouteID INTEGER NOT NULL CONSTRAINT Routeid_chk CHECK (RouteID > 0),
    IntermediateStops VARCHAR(20) NOT NULL,
    StopNumber INTEGER NOT NULL CONSTRAINT Stop_num CHECK (StopNumber > 0),
    PRIMARY KEY(RouteID, StopNumber)
);

-- Create DriverDetails table
CREATE TABLE DriverDetails (
    DriverID INTEGER,
    DriverName VARCHAR(20) NOT NULL,
    DriverPhone NUMERIC(10),
    Age NUMERIC(3),
    Date_Of_Join DATE,
    PRIMARY KEY (DriverID)
);

-- Create Ticket table
CREATE TABLE Ticket (
    BusRegnNo VARCHAR(15) NOT NULL,
    TicketPNR NUMBER,
    BookingDate DATE,
    TravelDate DATE,
    PRIMARY KEY(TicketPNR),
    CONSTRAINT dat_chk CHECK(TravelDate > BookingDate + 2),
    FOREIGN KEY(BusRegnNo) REFERENCES BusInfo(BusRegnNo)
);

-- Create SeatsBooked table
CREATE TABLE SeatsBooked (
    TicketPNR INTEGER,
    BookedSeats INTEGER,
    PRIMARY KEY(TicketPNR, BookedSeats)
);

-- Create SeatInfo table
CREATE TABLE SeatInfo (
    BusRegnNo VARCHAR(15) NOT NULL UNIQUE,
    SeatNo INTEGER CONSTRAINT SeatNo_chk CHECK(SeatNo > 40),
    Sleeper NUMERIC(1) DEFAULT 0,
    FOREIGN KEY(BusRegnNo) REFERENCES BusInfo(BusRegnNo) ON DELETE CASCADE
);

-- Create Passenger table
CREATE TABLE Passenger (
    ID NUMBER,
    BusRegnNo VARCHAR(15) NOT NULL,
    PassengerID INTEGER CONSTRAINT passid_chk CHECK(PassengerID > 0),
    PassengerName VARCHAR(20),
    PassengeGender VARCHAR(7),
    Age INTEGER CONSTRAINT age2_chk CHECK(Age > 5),
    PRIMARY KEY(PassengerID),
    FOREIGN KEY(ID) REFERENCES NonAdmin(ID) ON DELETE CASCADE,
    FOREIGN KEY(BusRegnNo) REFERENCES BusInfo(BusRegnNo)
);

-- Create Through table
CREATE TABLE Through (
    RouteID INTEGER,
    DriverID INTEGER,
    BusRegnNo VARCHAR(50) NOT NULL,
    TicketPNR INTEGER NOT NULL CONSTRAINT pnr4_chk CHECK(TicketPNR > 0),
    FOREIGN KEY (RouteID) REFERENCES RouteDetails(RouteID),
    FOREIGN KEY (DriverID) REFERENCES DriverDetails(DriverID),
    FOREIGN KEY (TicketPNR) REFERENCES Ticket(TicketPNR)
);

-- Display message
SELECT 'All tables created successfully!' AS Status FROM DUAL;