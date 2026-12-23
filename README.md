# RideSync – Real-Time Ride-Hailing Dispatch & Live Tracking System

## Project Overview
RideSync is a Python console-based application designed for real-time driver tracking, ride matching, trip management and zone-wise supply and demand monitoring.

## Technologies Used
- Python
- Microsoft SQL Server
- SQL Server Management Studio
- Visual Studio Code
- Git and GitHub

## Sprint 1 – Database Development

### Completed Tasks
- Created the project repository and layered folder structure.
- Designed the ER diagram with six entities and four foreign-key relationships.
- Created RideSyncDB with six tables.
- Implemented primary keys, foreign keys, UNIQUE, CHECK, DEFAULT and NOT NULL constraints.
- Created a composite index for location tracking.
- Inserted 250 sample records.
- Verified database constraints using valid and invalid records.

### Database Tables

| Table | Records |
|---|---:|
| Rider | 10 |
| Vehicle | 10 |
| Driver | 10 |
| LocationPing | 200 |
| Trip | 10 |
| Rating | 10 |
| Total | 250 |

## Database Execution
Execute the following SQL scripts in SSMS in order:

1. 01_create_database.sql
2. 02_insert_data.sql
3. 03_verify_schema.sql

## Project Status
Sprint 1: Database development and verification completed.

Next Sprint: Object-Oriented Programming and Domain Modelling.