# Vehicle Rental Management System (PostgreSQL)

## Project Overview
This project is a simple **Vehicle Rental Management System** implemented using **PostgreSQL**.  
It demonstrates how relational databases handle real-world entities such as **users**, **vehicles**, and **bookings**, and how these entities are connected using **foreign keys** and **SQL joins**.

The project focuses on:
- Database schema design
- Data insertion
- Writing SQL queries to retrieve meaningful business information

---

## Database Structure

### 1. Users Table
Stores information about customers and administrators.

**Key columns:**
- `id` – Primary key
- `name` – Customer name
- `email` – Unique email address
- `role` – Customer or Admin

---

### 2. Vehicles Table
Stores vehicle inventory details.

**Key columns:**
- `vehicle_id` – Primary key
- `name` – Vehicle name
- `type` – car / bike / truck
- `rental_price` – Price per day
- `status` – available / rented / maintenance

---

### 3. Bookings Table
Stores rental booking information.

**Key columns:**
- `booking_id` – Primary key
- `user_id` – Foreign key → users
- `vehicle_id` – Foreign key → vehicles
- `start_date`, `end_date`
- `status` – pending / confirmed / completed
- `total_cost`

---

## Relationships
- One **user** can have many **bookings**
- One **vehicle** can have many **bookings**
- Bookings link users and vehicles using foreign keys

---

## Queries Explanation

All SQL queries used in this project are documented in **`queries.sql`**.  
These queries demonstrate:
- Basic `SELECT`
- `JOIN` operations
- Filtering with `WHERE`
- Aggregation (`SUM`, `COUNT`)
- Real-world reporting queries

---

## Technologies Used
- PostgreSQL
- SQL

---

## How to Run
1. Create the tables using the provided schema.
2. Insert the sample data.
3. Execute queries from `queries.sql`.

---

