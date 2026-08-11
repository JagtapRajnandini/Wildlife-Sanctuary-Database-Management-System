# Wildlife Sanctuary Management System

## Overview
A console-based backend database management system for a wildlife sanctuary. This application interfaces with a MySQL relational database to manage animal records, staff assignments, habitat logistics, medical logs, and feeding schedules. 

## Features
* Securely tracks animal health records and feeding logs.
* Automates complex data retrieval, including habitat capacity and staff assignments.
* Enforces data integrity through a strict normalized schema.
* Extensible console interface interacting with a MySQL backend via JDBC.

## Tech Stack
* **Language:** Java 17+
* **Database:** MySQL 8+
* **API:** JDBC (Java Database Connectivity)

## Database Design
The relational database is normalized to the Third Normal Form (3NF) to eliminate transitive and partial dependencies. 
* **Entities:** `animals`, `species`, `habitats`, `staff`, `health_records`, `food_items`, `feeding_log`, `conservation_programs`.
* **Relationships:** Enforces entity relationships via strict foreign keys (e.g., Many-to-Many junction tables for `program_animals`).

## DBMS Concepts Demonstrated
* 3NF Normalization
* DDL/DML Operations
* Primary & Foreign Keys (CASCADE/RESTRICT)
* CHECK and UNIQUE Constraints
* Joins (INNER, LEFT) & Aggregate Functions
* Database Views (Role-based access views)
* Stored Procedures & User-Defined Functions (UDF)
* PreparedStatements (SQL Injection Prevention)

## Project Structure
```text
Wildlife-Sanctuary-Management-System/
├── src/
│   ├── Main.java
│   ├── DatabaseManager.java
│   └── Config.java
├── sql/
│   ├── 01_schema.sql
│   ├── 02_data.sql
│   ├── 03_views.sql
│   ├── 04_procedures.sql
│   ├── 05_functions.sql
│   └── 06_queries.sql
├── db.properties.example
├── .gitignore
└── README.md