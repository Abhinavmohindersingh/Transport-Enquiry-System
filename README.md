# 🚌 Bus Transport Enquiry System

A comprehensive database management system designed to manage various aspects of a bus transport company's operations, providing real-time information to passengers and efficient management tools for operators.

![Oracle](https://img.shields.io/badge/Oracle-F80000?style=for-the-badge&logo=oracle&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![PLSQL](https://img.shields.io/badge/PL%2FSQL-F80000?style=for-the-badge&logo=oracle&logoColor=white)

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Database Architecture](#database-architecture)
- [Project Structure](#project-structure)
- [Installation & Setup](#installation--setup)
- [Database Schema](#database-schema)
- [Usage Examples](#usage-examples)
- [API Documentation](#api-documentation)
- [Contributors](#contributors)
- [Academic Information](#academic-information)

## 🌟 Overview

The Bus Transport Enquiry System is a software-based solution designed to assist commuters in accessing information related to bus schedules, routes, fares, and other important details. The system serves as a one-stop solution for individuals who rely on public transportation, providing them with a user-friendly interface to plan their daily commute and ensure timely arrival at their destination.

### Key Benefits

- **Real-time Information**: Access up-to-date bus schedules, routes, and delays
- **Fare Management**: Transparent pricing information for informed travel decisions
- **Route Optimization**: Efficient route planning for both passengers and operators
- **Fleet Management**: Comprehensive bus and driver management system
- **Data Analytics**: SQL-based analytics for operational insights
- **Multi-agency Support**: Handle multiple bus operators in a single system

## ✨ Features

### 🎫 For Passengers

- Real-time bus tracking and schedule information
- Route planning with intermediate stops
- Fare calculation and ticket booking
- Seat reservation system
- Travel history and booking management

### 🚐 For Operators

- Fleet management and monitoring
- Driver assignment and tracking
- Revenue analysis and reporting
- Route optimization tools
- Performance analytics and insights

### 👨‍💼 For Administrators

- Multi-agency support and management
- User management system (Admin/Non-Admin roles)
- System configuration and maintenance
- Comprehensive reporting and analytics
- Data export and backup utilities

## 🏗️ Database Architecture

The system follows a **Third Normal Form (3NF)** database design with comprehensive normalization to ensure data integrity and minimize redundancy.

### Core Components

```mermaid
graph TB
    A[User Management] --> B[UserTable]
    A --> C[Admin]
    A --> D[NonAdmin]

    E[Fleet Management] --> F[BusInfo]
    E --> G[AgencyDetails]
    E --> H[DriverDetails]

    I[Route Management] --> J[RouteDetails]
    I --> K[BusStops]
    I --> L[BusSchedule]

    M[Booking System] --> N[Ticket]
    M --> O[SeatsBooked]
    M --> P[Passenger]

    Q[System Tables] --> R[TimeForTravel]
    Q --> S[SeatInfo]
    Q --> T[Through]
```

### Entity Relationship Diagram

```mermaid
erDiagram
    UserTable ||--o{ NonAdmin : "1:1"
    UserTable ||--o{ Admin : "1:1"
    Admin ||--o{ BusInfo : "1:M"
    Admin ||--o{ AgencyDetails : "1:1"

    BusInfo ||--o{ BusSchedule : "1:M"
    BusInfo ||--o{ Ticket : "1:M"
    BusInfo ||--o{ SeatInfo : "1:M"
    BusInfo ||--o{ Passenger : "1:M"

    RouteDetails ||--o{ BusSchedule : "1:M"
    RouteDetails ||--o{ BusStops : "1:M"
    RouteDetails ||--o{ Through : "1:M"

    BusSchedule ||--o{ TimeForTravel : "1:1"
    BusSchedule ||--o{ Through : "1:M"

    Ticket ||--o{ SeatsBooked : "1:M"
    Ticket ||--o{ Through : "1:M"

    DriverDetails ||--o{ Through : "1:M"
    NonAdmin ||--o{ Passenger : "1:M"

    UserTable {
        NUMBER ID PK
        VARCHAR Email UK
        VARCHAR Name
        VARCHAR Password
        VARCHAR Usertype
    }

    BusInfo {
        VARCHAR BusRegnNo PK
        VARCHAR AgencyName FK
        INTEGER TotalSeats
        NUMERIC AC
        VARCHAR LocationName
        NUMERIC Latitude
        NUMERIC Longitude
    }

    RouteDetails {
        INTEGER RouteID PK
        VARCHAR RouteName
        VARCHAR Source
        VARCHAR Destination
        NUMERIC AproxDistance
    }

    Ticket {
        NUMBER TicketPNR PK
        VARCHAR BusRegnNo FK
        DATE BookingDate
        DATE TravelDate
    }
```

## 📁 Project Structure

```
Transport-Enquiry-System/
├── README.md                           # This file
├── docs/                              # Documentation
│   ├── ER_Diagram.pdf                 # Original ER Diagram
│   ├── Project_Report.pdf             # Academic report
│   └── Database_Design.md             # Detailed design docs
├── sql/                               # Core SQL files
│   ├── create_table.sql              # Database schema creation
│   ├── insert_sample_data.sql        # Sample data insertion
│   ├── triggers_and_procedures.sql   # Business logic
│   ├── sample_queries.sql            # Example queries
│   └── cleanup.sql                   # Database cleanup
├── scripts/                          # Utility scripts
│   ├── setup_database.sh            # Automated setup
│   ├── run_all_scripts.sql          # Complete execution
│   └── export_data.sql              # Data export utilities
└── output/                           # Generated reports
    ├── sample_output.csv             # Sample exports
    └── query_results.txt             # Query outputs
```

## 🚀 Installation & Setup

### Prerequisites

- **Oracle Database** 11g or later
- **SQL\*Plus** or Oracle SQL Developer
- **Unix/Linux/macOS** for shell scripts (optional)

### Quick Start

1. **Clone the repository**

   ```bash
   git clone <repository-url>
   cd Transport-Enquiry-System
   ```

2. **Automated Setup** (Recommended)

   ```bash
   chmod +x scripts/setup_database.sh
   ./scripts/setup_database.sh
   ```

3. **Manual Setup**

   ```sql
   -- Connect to Oracle Database
   sqlplus username/password@database

   -- Execute setup scripts in order
   @scripts/run_all_scripts.sql
   ```

### Step-by-Step Manual Installation

```bash
# 1. Create all tables
sqlplus> @sql/create_table.sql

# 2. Insert sample data
sqlplus> @sql/insert_sample_data.sql

# 3. Create triggers and procedures
sqlplus> @sql/triggers_and_procedures.sql

# 4. Test with sample queries
sqlplus> @sql/sample_queries.sql
```

## 🗄️ Database Schema

### Core Tables (15 Total)

| Table           | Purpose                      | Key Relationships                 |
| --------------- | ---------------------------- | --------------------------------- |
| `UserTable`     | Central user management      | Primary table for all users       |
| `Admin`         | Agency administrator details | Links to UserTable and BusInfo    |
| `NonAdmin`      | Passenger information        | Links to UserTable and Passenger  |
| `BusInfo`       | Bus fleet details            | Central bus information           |
| `RouteDetails`  | Route information            | Links to BusSchedule and BusStops |
| `BusSchedule`   | Bus timing and pricing       | Links buses to routes             |
| `Ticket`        | Booking records              | Links to passengers and buses     |
| `DriverDetails` | Driver information           | Links to Through table            |

### Data Validation Rules

```mermaid
graph LR
    A[Data Validation] --> B[Phone: 10 digits]
    A --> C[Travel Date: Booking + 2 days]
    A --> D[Age: Minimum 5 years]
    A --> E[Time: 24-hour format]
    A --> F[Fare: Positive values]
    A --> G[Route ID: Greater than 0]
```

### Key Constraints

- **Primary Keys**: Unique identification for all entities
- **Foreign Keys**: Referential integrity across tables
- **Check Constraints**: Business rule validation
- **Unique Constraints**: Prevent duplicate critical data

## 💻 Usage Examples

### Basic Queries

**Find buses for a specific route:**

```sql
SELECT bi.BusRegnNo, bi.AgencyName, bs.StartTime, bs.Fare, bs.TravelTime
FROM BusInfo bi
JOIN BusSchedule bs ON bi.BusRegnNo = bs.BusRegnNo
JOIN RouteDetails rd ON bs.RouteID = rd.RouteID
WHERE rd.Source = 'Bangalore' AND rd.Destination = 'Chennai'
ORDER BY bs.StartTime;
```

**Check seat availability:**

```sql
SELECT bi.BusRegnNo,
       (bi.TotalSeats - bs.ReservedSeats) AS AvailableSeats,
       bs.Fare, bs.StartTime
FROM BusInfo bi
JOIN BusSchedule bs ON bi.BusRegnNo = bs.BusRegnNo
WHERE bi.BusRegnNo = 'BUS1234';
```

**Agency revenue analysis:**

```sql
CALL totalrevenue();
-- Or manual query:
SELECT AgencyName, SUM(fare) AS TotalRevenue
FROM BusInfo NATURAL JOIN BusSchedule
GROUP BY AgencyName
ORDER BY TotalRevenue DESC;
```

### Advanced Analytics

**Peak time analysis:**

```sql
SELECT
    CASE
        WHEN StartTime BETWEEN 6 AND 12 THEN 'Morning (6-12)'
        WHEN StartTime BETWEEN 12 AND 18 THEN 'Afternoon (12-18)'
        WHEN StartTime BETWEEN 18 AND 24 THEN 'Evening (18-24)'
        ELSE 'Night/Early Morning'
    END AS TimeSlot,
    COUNT(*) AS NumberOfBuses,
    AVG(Fare) AS AverageFare,
    SUM(ReservedSeats) AS TotalBookings
FROM BusSchedule
GROUP BY CASE
    WHEN StartTime BETWEEN 6 AND 12 THEN 'Morning (6-12)'
    WHEN StartTime BETWEEN 12 AND 18 THEN 'Afternoon (12-18)'
    WHEN StartTime BETWEEN 18 AND 24 THEN 'Evening (18-24)'
    ELSE 'Night/Early Morning'
END
ORDER BY NumberOfBuses DESC;
```

## 🔧 API Documentation

### Stored Procedures

#### `totalrevenue()`

Generates agency-wise revenue report.

```sql
CALL totalrevenue();
```

#### `get_route_schedule(route_id)`

Returns complete schedule for a specific route.

```sql
CALL get_route_schedule(1);
```

#### `check_seat_availability(bus_regno)`

Check available seats for a specific bus.

```sql
CALL check_seat_availability('BUS1234');
```

#### `get_passenger_details(ticket_pnr)`

Retrieve complete passenger and booking information.

```sql
CALL get_passenger_details(1006);
```

### Triggers

#### `TimeTravel`

Automatically calculates end times when bus schedules are added.

#### `at_least_one_trips`

Ensures buses maintain at least one trip assignment.

### Data Export Utilities

```sql
-- Export all data
CALL generate_all_exports();

-- Export specific agency data
CALL export_agency_data('ABC Bus Company');

-- Export bookings by date range
CALL export_bookings_by_date('01-MAY-2023', '31-MAY-2023');
```

## 📊 Sample Data Overview

The system includes comprehensive sample data:

- **4 Users** (2 Admin, 2 Non-Admin)
- **2 Bus Agencies** with multiple buses
- **4 Routes** covering major Indian cities
- **Multiple Bookings** with seat reservations
- **Driver Assignments** and schedules

### Sample Routes

- **Bangalore ↔ Chennai** (500 km)
- **Bangalore ↔ Tirupur** (700 km)
- Various intermediate stops

## 🧹 Maintenance

### Database Cleanup

```sql
-- WARNING: This will delete all data
@sql/cleanup.sql
```

### System Statistics

```sql
-- Check system health
SELECT 'Total Users' AS Metric, COUNT(*) AS Count FROM UserTable
UNION ALL
SELECT 'Total Buses' AS Metric, COUNT(*) AS Count FROM BusInfo
UNION ALL
SELECT 'Total Routes' AS Metric, COUNT(*) AS Count FROM RouteDetails;
```

## 🚀 Future Enhancements

- [ ] **Mobile Application** - React Native/Flutter implementation
- [ ] **Real-time GPS** - Live bus tracking integration
- [ ] **Payment Gateway** - Online payment processing
- [ ] **Analytics Dashboard** - Advanced reporting interface
- [ ] **API Development** - RESTful services for third-party integration
- [ ] **Machine Learning** - Predictive analytics for route optimization

### Learning Outcomes Achieved

✅ **Database Normalization** - Applied 3NF principles  
✅ **Complex SQL Queries** - Advanced joins and aggregations  
✅ **PL/SQL Programming** - Triggers, procedures, and cursors  
✅ **Constraint Design** - Business rule implementation  
✅ **Real-world Modeling** - Transportation domain expertise

## 📚 Technical References

1. [Oracle Live SQL](https://livesql.oracle.com/) - Online Oracle development
2. [Oracle Tutorial Basics](https://www.oracletutorial.com/oracle-basics/) - Learning resource
3. [PL/SQL Triggers](https://www.tutorialspoint.com/plsql/plsql_triggers.htm) - Trigger documentation
4. [PL/SQL Procedures](https://www.tutorialspoint.com/plsql/plsql_procedures.htm) - Procedure guide
5. [PL/SQL Cursors](https://www.tutorialspoint.com/plsql/plsql_cursors.htm) - Cursor tutorial

## 📄 License

This project is developed for **academic purposes** as part of the Database Management Systems course at Thapar Institute of Engineering and Technology. All rights reserved by the contributing students and the institution.
