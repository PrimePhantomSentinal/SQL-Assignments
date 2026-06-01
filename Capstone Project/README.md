# Hospital Management System Database

A relational database project built in SQL to model the core operations of a hospital. This project includes database creation scripts, sample data insertion, and query files for generating healthcare-related insights.

## Overview

This project simulates a Hospital Management System using a structured MySQL database. It covers essential hospital workflows such as managing doctors, patients, appointments, medical records, medicines, prescriptions, wards, and admissions.

The project demonstrates:

- Relational database design
- Use of primary and foreign keys
- Data normalization
- Sample data seeding
- SQL querying for reporting and analysis

## Features

- Normalized relational schema with clear table relationships
- Dedicated tables for doctors, patients, appointments, medical records, medicines, prescriptions, wards, and admissions
- Sample hospital data for testing and practice
- Query file containing useful reporting and analysis examples
- MySQL-compatible syntax suitable for academic and portfolio use

## Database Schema

The database contains the following tables:

| Table | Description |
| :--- | :--- |
| `specialization` | Stores medical specialization names such as Cardiology and Neurology |
| `doctor` | Stores doctor details and links each doctor to a specialization |
| `patient` | Stores patient demographic and medical details |
| `appointment` | Stores appointment details between patients and doctors |
| `medical_record` | Stores patient diagnosis, treatment, and record date |
| `medicine` | Stores medicine names and descriptions |
| `prescription` | Links appointments with prescribed medicines and dosage instructions |
| `ward` | Stores ward names and ward types such as ICU, General, and Emergency |
| `admission` | Tracks patient admissions, discharges, ward allocation, and admission reason |

## File Structure

```text
Capstone Project/
├── Hospital_db.sql
├── Hospital_simple_queries.sql
└── README.md
```

## SQL Files

### `Hospital_db.sql`

This file:

- Drops the existing `hospital_db` database if it already exists
- Creates the `hospital_db` database
- Defines all tables with primary and foreign key constraints
- Inserts sample data into every table

### `Hospital_simple_queries.sql`

This file includes example queries to:

- View appointment details with patient and doctor names
- Count the total number of appointments handled by each doctor
- Find patients who have never booked an appointment
- Identify the most frequently prescribed medicines
- Calculate average ward stay duration
- View medical records for a specific patient
- Find doctors by specialization
- Show appointments scheduled for the current date
- List the latest admissions

## Technologies Used

- MySQL
- SQL

## How to Run

### 1. Create the database

Run the main SQL script:

```bash
mysql -u root -p < Hospital_db.sql
```

### 2. Run the query file

After creating the database, execute:

```bash
mysql -u root -p hospital_db < Hospital_simple_queries.sql
```

## Use Cases

This project can be used for:

- SQL practice
- Database design learning
- Academic submission
- Portfolio demonstration
- Beginner-level healthcare database analysis

## Purpose

This project was created to demonstrate practical knowledge of SQL, relational database design, and query writing through a real-world hospital management scenario.

## License

This project is intended for educational and portfolio use.
