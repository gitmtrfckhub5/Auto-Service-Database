
-- Create database tables for Auto Service

PRAGMA foreign_keys = ON;

-- 1. Clients
CREATE TABLE clients (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    phone TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE
);

-- 2. Cars
CREATE TABLE cars (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    brand TEXT NOT NULL,
    model TEXT NOT NULL,
    production_year INTEGER NOT NULL
        CHECK (production_year BETWEEN 1950 AND 2026),
    license_plate TEXT NOT NULL UNIQUE,
    client_id INTEGER NOT NULL,
    FOREIGN KEY (client_id) REFERENCES clients(id)
);

-- 3. Employees
CREATE TABLE employees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    specialization TEXT NOT NULL,
    salary REAL NOT NULL CHECK (salary > 0)
);

-- 4. Repair orders
CREATE TABLE repair_orders (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    car_id INTEGER NOT NULL,
    employee_id INTEGER NOT NULL,
    acceptance_date TEXT NOT NULL DEFAULT (date('now')),
    completion_date TEXT,
    status TEXT NOT NULL DEFAULT 'Принят'
        CHECK (status IN ('Принят', 'В работе', 'Завершен', 'Отменен')),
    FOREIGN KEY (car_id) REFERENCES cars(id),
    FOREIGN KEY (employee_id) REFERENCES employees(id),
    CHECK (completion_date IS NULL OR completion_date >= acceptance_date)
);

-- 5. Services
CREATE TABLE services (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    service_name TEXT NOT NULL UNIQUE,
    base_cost REAL NOT NULL CHECK (base_cost >= 0)
);

-- 6. Services included in repair orders
CREATE TABLE repair_order_services (
    repair_order_id INTEGER NOT NULL,
    service_id INTEGER NOT NULL,
    actual_cost REAL NOT NULL CHECK (actual_cost >= 0),
    PRIMARY KEY (repair_order_id, service_id),
    FOREIGN KEY (repair_order_id) REFERENCES repair_orders(id),
    FOREIGN KEY (service_id) REFERENCES services(id)
);

-- 7. Spare parts
CREATE TABLE spare_parts (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    part_name TEXT NOT NULL UNIQUE,
    price REAL NOT NULL CHECK (price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0
        CHECK (stock_quantity >= 0)
);

-- 8. Spare parts included in repair orders
CREATE TABLE repair_order_parts (
    repair_order_id INTEGER NOT NULL,
    spare_part_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    price_at_use REAL NOT NULL CHECK (price_at_use >= 0),
    PRIMARY KEY (repair_order_id, spare_part_id),
    FOREIGN KEY (repair_order_id) REFERENCES repair_orders(id),
    FOREIGN KEY (spare_part_id) REFERENCES spare_parts(id)
);
