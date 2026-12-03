
-- Test data for Auto Service Database

PRAGMA foreign_keys = ON;

-- 1. Clients
INSERT INTO clients (id, first_name, last_name, phone, email) VALUES
(1, 'Ivan', 'Petrenko', '+380501111111', 'ivan@gmail.com'),
(2, 'Anna', 'Kovalenko', '+380502222222', 'anna@gmail.com'),
(3, 'Maksym', 'Shevchenko', '+380503333333', 'maksym@gmail.com'),
(4, 'Olena', 'Bondarenko', '+380504444444', 'olena@gmail.com'),
(5, 'Andrii', 'Melnyk', '+380505555555', 'andrii@gmail.com'),
(6, 'Maria', 'Tkachenko', '+380506666666', 'maria@gmail.com');

-- 2. Cars
INSERT INTO cars (id, brand, model, production_year, license_plate, client_id) VALUES
(1, 'Toyota', 'Camry', 2018, 'AA1111AA', 1),
(2, 'Volkswagen', 'Passat', 2016, 'AA2222AA', 2),
(3, 'BMW', 'X5', 2020, 'AA3333AA', 3),
(4, 'Audi', 'A4', 2019, 'AA4444AA', 4),
(5, 'Ford', 'Focus', 2015, 'AA5555AA', 5),
(6, 'Honda', 'Civic', 2021, 'AA6666AA', 6),
(7, 'Skoda', 'Octavia', 2017, 'AA7777AA', 1),
(8, 'Renault', 'Megane', 2014, 'AA8888AA', 2),
(9, 'Hyundai', 'Tucson', 2022, 'AA9999AA', 3),
(10, 'Nissan', 'Qashqai', 2023, 'AA1010AA', 4);

-- 3. Employees
INSERT INTO employees (id, first_name, last_name, specialization, salary) VALUES
(1, 'Oleksandr', 'Ivanenko', 'Engine repair', 25000),
(2, 'Serhii', 'Bondar', 'Auto electrician', 23000),
(3, 'Dmytro', 'Koval', 'Chassis repair', 22000),
(4, 'Viktor', 'Moroz', 'Diagnostics', 24000),
(5, 'Petro', 'Savchenko', 'Transmission repair', 26000);

-- 4. Repair orders
INSERT INTO repair_orders
(id, car_id, employee_id, acceptance_date, completion_date, status) VALUES
(1, 1, 1, '2026-01-10', '2026-01-12', 'Завершен'),
(2, 1, 2, '2026-02-05', '2026-02-06', 'Завершен'),
(3, 1, 1, '2026-03-15', '2026-03-18', 'Завершен'),
(4, 2, 3, '2026-01-20', '2026-01-22', 'Завершен'),
(5, 2, 3, '2026-04-10', NULL, 'В работе'),
(6, 3, 4, '2026-02-01', '2026-02-02', 'Завершен'),
(7, 3, 1, '2026-05-12', '2026-05-14', 'Завершен'),
(8, 3, 4, '2026-06-01', NULL, 'В работе'),
(9, 4, 2, '2026-03-05', '2026-03-07', 'Завершен'),
(10, 4, 2, '2026-07-10', NULL, 'Принят'),
(11, 5, 5, '2026-08-01', '2026-08-04', 'Завершен'),
(12, 6, 5, '2026-09-15', NULL, 'В работе');

-- 5. Services
INSERT INTO services (id, service_name, base_cost) VALUES
(1, 'Engine diagnostics', 800),
(2, 'Oil change', 1200),
(3, 'Brake pad replacement', 1800),
(4, 'Suspension repair', 3500),
(5, 'Computer diagnostics', 1000),
(6, 'Battery replacement', 900),
(7, 'Transmission repair', 5000),
(8, 'Air conditioner repair', 2500);

-- 6. Services in repair orders
INSERT INTO repair_order_services
(repair_order_id, service_id, actual_cost) VALUES
(1, 1, 800),
(1, 2, 1200),
(2, 3, 1800),
(3, 4, 3500),
(3, 1, 800),
(4, 5, 1000),
(4, 2, 1200),
(5, 7, 5500),
(6, 1, 800),
(6, 6, 900),
(7, 4, 4000),
(7, 3, 1800),
(8, 8, 2500),
(9, 2, 1200),
(9, 5, 1000),
(10, 3, 1800),
(11, 7, 6000),
(12, 4, 3500);

-- 7. Spare parts
INSERT INTO spare_parts (id, part_name, price, stock_quantity) VALUES
(1, 'Oil filter', 350, 20),
(2, 'Air filter', 500, 15),
(3, 'Brake pads', 1800, 4),
(4, 'Engine oil', 900, 30),
(5, 'Car battery', 3500, 3),
(6, 'Spark plugs', 400, 12),
(7, 'Shock absorber', 2200, 2),
(8, 'Timing belt', 1500, 8),
(9, 'Clutch kit', 4500, 4),
(10, 'AC filter', 600, 1);

-- 8. Spare parts used in repair orders
INSERT INTO repair_order_parts
(repair_order_id, spare_part_id, quantity, price_at_use) VALUES
(1, 1, 1, 350),
(1, 4, 4, 900),
(2, 3, 1, 1800),
(3, 7, 2, 2200),
(3, 2, 1, 500),
(4, 1, 1, 350),
(5, 9, 1, 4500),
(5, 8, 1, 1500),
(6, 6, 4, 400),
(6, 4, 4, 900),
(7, 7, 2, 2200),
(7, 3, 1, 1800),
(8, 10, 1, 600),
(9, 2, 1, 500),
(9, 1, 1, 350),
(10, 3, 2, 1800),
(11, 9, 1, 4500),
(12, 5, 1, 3500);
