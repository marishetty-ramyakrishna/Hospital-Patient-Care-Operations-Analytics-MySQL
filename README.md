# Hospital Patient Care Operations Analytics using MySQL

## 📌 Project Overview

The **Hospital Patient Care Operations Analytics** project is a MySQL-based database project designed to manage and analyze hospital patient-care operations.

The project focuses on storing structured hospital data and extracting useful insights using SQL queries. It covers patients, doctors, appointments, treatments, rooms, and other related hospital operations.

## 🎯 Objectives

* Manage hospital data using MySQL.
* Understand relationships between different hospital entities.
* Analyze patient appointments and treatments.
* Track doctors and their assigned patients.
* Analyze room and treatment information.
* Use SQL queries to generate meaningful insights.
* Practice SQL concepts used in real-world data analysis.

## 🗂️ Main Entities

The database contains tables representing important hospital operations:

* **Patients** – Patient personal and medical-related information.
* **Doctors** – Doctor details and specializations.
* **Appointments** – Patient appointments with doctors.
* **Treatments** – Treatments provided to patients.
* **Rooms** – Hospital room information and assignments.

### 🔗 Relationship Flow

```text
Patients
   ↓
Appointments
   ↓
Doctors

Patients
   ↓
Treatments
   ↓
Doctors

Rooms
   ↓
Treatments
```

## 🛠️ Technologies Used

* **MySQL**
* **MySQL Workbench**
* SQL

## 📚 SQL Concepts Covered

This project demonstrates practical SQL concepts including:

* Database and table creation
* Primary Keys
* Foreign Keys
* Constraints
* `NOT NULL`
* `UNIQUE`
* `DEFAULT`
* `CHECK`
* `INSERT`
* `UPDATE`
* `DELETE`
* `SELECT`
* Filtering using `WHERE`
* Sorting using `ORDER BY`
* `GROUP BY`
* `HAVING`
* Aggregate Functions
* String Functions
* Date Functions
* Conditional Functions
* Joins
* Subqueries
* Common Table Expressions (CTEs)
* Window Functions
* Stored Procedures
* Triggers

## 📊 Project Analysis

The database can be used to answer questions such as:

* How many patients are registered?
* Which doctors have the most appointments?
* How many appointments are scheduled for each doctor?
* Which patients received specific treatments?
* What are the most common treatments?
* How many patients are assigned to each room?
* Which doctors handle the highest number of patients?
* What is the distribution of appointments?
* Which treatments are most frequently performed?

## 📁 Project Structure

```text
Hospital-Patient-Care-Operations-Analytics-MySQL/
│
├── Hospital_Patient_Care_Operations_Analytics.sql
├── README.md
└── screenshots/
    ├── database_schema.png
    ├── table_creation.png
    └── sql_queries.png
```

## 🚀 How to Run the Project

### 1. Install MySQL

Install **MySQL Server** and **MySQL Workbench**.

### 2. Open MySQL Workbench

Open the SQL project file:

```text
Hospital_Patient_Care_Operations_Analytics.sql
```

### 3. Create the Database

Run the database creation commands.

```sql
CREATE DATABASE hospital_analytics;
USE hospital_analytics;
```

### 4. Create Tables

Execute the table creation queries in the SQL file.

### 5. Insert Data

Run the `INSERT` queries to populate the tables.

### 6. Execute Analysis Queries

Run the SQL analysis queries to generate insights from the hospital data.

## 📈 Key Learning Outcomes

Through this project, I gained practical experience in:

* Designing a relational database.
* Creating relationships between tables.
* Working with primary and foreign keys.
* Writing SQL queries for data analysis.
* Using joins and subqueries.
* Performing aggregations and grouping.
* Using advanced SQL concepts such as CTEs and window functions.
* Creating stored procedures and triggers.
* Understanding how SQL can be applied to real-world healthcare operations.

## 👩‍💻 Author

**Ramyakrishna Marishetty**

B.Tech – Computer Science & Engineering (AI & ML) 2026 - graduated

---

⭐ If you find this project useful, feel free to explore the SQL queries and analysis.
