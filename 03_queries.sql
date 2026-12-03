
-- 14 SQL queries for Auto Service Database

-- 1. Cars with their owners
SELECT
    cars.id,
    cars.brand,
    cars.model,
    cars.license_plate,
    clients.first_name,
    clients.last_name
FROM cars
JOIN clients ON cars.client_id = clients.id;


-- 2. Repair orders with car and employee information
SELECT
    repair_orders.id AS order_id,
    cars.brand,
    cars.model,
    employees.first_name || ' ' || employees.last_name AS employee,
    repair_orders.acceptance_date,
    repair_orders.status
FROM repair_orders
JOIN cars ON repair_orders.car_id = cars.id
JOIN employees ON repair_orders.employee_id = employees.id;


-- 3. Services performed in each repair order
SELECT
    repair_orders.id AS order_id,
    services.service_name,
    repair_order_services.actual_cost
FROM repair_order_services
JOIN repair_orders
    ON repair_order_services.repair_order_id = repair_orders.id
JOIN services
    ON repair_order_services.service_id = services.id
ORDER BY repair_orders.id;


-- 4. Spare parts used in repair orders
SELECT
    repair_orders.id AS order_id,
    spare_parts.part_name,
    repair_order_parts.quantity,
    repair_order_parts.price_at_use,
    repair_order_parts.quantity * repair_order_parts.price_at_use AS total_price
FROM repair_order_parts
JOIN repair_orders
    ON repair_order_parts.repair_order_id = repair_orders.id
JOIN spare_parts
    ON repair_order_parts.spare_part_id = spare_parts.id
ORDER BY repair_orders.id;


-- 5. Cars that have never been repaired
SELECT
    cars.id,
    cars.brand,
    cars.model,
    cars.license_plate
FROM cars
LEFT JOIN repair_orders ON cars.id = repair_orders.car_id
WHERE repair_orders.id IS NULL;


-- 6. Number of repair orders for each employee
SELECT
    employees.id,
    employees.first_name || ' ' || employees.last_name AS employee,
    COUNT(repair_orders.id) AS orders_count
FROM employees
LEFT JOIN repair_orders
    ON employees.id = repair_orders.employee_id
GROUP BY employees.id;


-- 7. Total cost of services for each repair order
SELECT
    repair_orders.id AS order_id,
    COALESCE(SUM(repair_order_services.actual_cost), 0) AS services_total
FROM repair_orders
LEFT JOIN repair_order_services
    ON repair_orders.id = repair_order_services.repair_order_id
GROUP BY repair_orders.id
ORDER BY repair_orders.id;


-- 8. Total cost of spare parts for each repair order
SELECT
    repair_orders.id AS order_id,
    COALESCE(SUM(repair_order_parts.quantity * repair_order_parts.price_at_use), 0)
        AS parts_total
FROM repair_orders
LEFT JOIN repair_order_parts
    ON repair_orders.id = repair_order_parts.repair_order_id
GROUP BY repair_orders.id
ORDER BY repair_orders.id;


-- 9. Total income from services and spare parts
SELECT
    (SELECT COALESCE(SUM(actual_cost), 0)
     FROM repair_order_services)
    +
    (SELECT COALESCE(SUM(quantity * price_at_use), 0)
     FROM repair_order_parts) AS total_income;


-- 10. Employee who handled the largest number of orders
WITH employee_orders AS (
    SELECT
        employees.id,
        employees.first_name || ' ' || employees.last_name AS employee,
        COUNT(repair_orders.id) AS orders_count
    FROM employees
    LEFT JOIN repair_orders
        ON employees.id = repair_orders.employee_id
    GROUP BY employees.id
)
SELECT *
FROM employee_orders
WHERE orders_count = (SELECT MAX(orders_count) FROM employee_orders);

-- 11. Average repair cost
WITH service_totals AS (
    SELECT
        repair_order_id,
        SUM(actual_cost) AS service_cost
    FROM repair_order_services
    GROUP BY repair_order_id
),
parts_totals AS (
    SELECT
        repair_order_id,
        SUM(quantity * price_at_use) AS parts_cost
    FROM repair_order_parts
    GROUP BY repair_order_id
)
SELECT
    ROUND(
        AVG(
            COALESCE(service_totals.service_cost, 0) +
            COALESCE(parts_totals.parts_cost, 0)
        ),
        2
    ) AS average_repair_cost
FROM repair_orders
LEFT JOIN service_totals
    ON repair_orders.id = service_totals.repair_order_id
LEFT JOIN parts_totals
    ON repair_orders.id = parts_totals.repair_order_id;


-- 12. Spare parts with less than five items in stock
SELECT
    id,
    part_name,
    price,
    stock_quantity
FROM spare_parts
WHERE stock_quantity < 5;


-- 13. Repair orders with a total cost greater than 10000
WITH order_totals AS (
    SELECT
        repair_orders.id,
        COALESCE((
            SELECT SUM(actual_cost)
            FROM repair_order_services
            WHERE repair_order_id = repair_orders.id
        ), 0)
        +
        COALESCE((
            SELECT SUM(quantity * price_at_use)
            FROM repair_order_parts
            WHERE repair_order_id = repair_orders.id
        ), 0) AS repair_total
    FROM repair_orders
)
SELECT *
FROM order_totals
WHERE repair_total > 10000
ORDER BY repair_total DESC;


-- 14. Clients who visited the service more than two times
SELECT
    clients.id,
    clients.first_name,
    clients.last_name,
    COUNT(repair_orders.id) AS visits_count
FROM clients
JOIN cars ON clients.id = cars.client_id
JOIN repair_orders ON cars.id = repair_orders.car_id
GROUP BY clients.id
HAVING COUNT(repair_orders.id) > 2;
