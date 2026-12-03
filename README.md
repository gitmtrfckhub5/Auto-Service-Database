# Auto Service Database

## Project Description

This project is a database for an auto service center. It is designed to manage customers, cars, employees, repair orders, services, and spare parts.

The database was created using SQLite.

## Database Tables

The database contains 8 main tables:

1. `clients` — customer information.
2. `cars` — car information.
3. `employees` — employee information.
4. `repair_orders` — repair orders and their statuses.
5. `services` — available repair services.
6. `repair_order_services` — services included in repair orders.
7. `spare_parts` — spare parts and their stock quantities.
8. `repair_order_parts` — spare parts used in repair orders.

## Database Relationships

- One client can have multiple cars.
- One car can have multiple repair orders.
- One employee can handle multiple repair orders.
- Repair orders and services have a many-to-many relationship.
- Repair orders and spare parts have a many-to-many relationship.

## Project Files

- `01_create_tables.sql` — creates the database tables and relationships.
- `02_insert_data.sql` — inserts sample data.
- `03_queries.sql` — contains 14 SQL queries for data analysis.
- `normalization.md` — describes database normalization.
- `auto_service_db.db` — SQLite database file.

## How to Run the Project

1. Install DB Browser for SQLite.
2. Open `auto_service_db.db`.
3. Open the Execute SQL tab.
4. Open and execute SQL queries from `03_queries.sql`.

To create the database from scratch, execute `01_create_tables.sql` first and then `02_insert_data.sql`.

## Technologies Used

- SQLite
- SQL
- DB Browser for SQLite

## Conclusion

This project demonstrates database design, table relationships, data insertion, SQL queries, and database normalization.