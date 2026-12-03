# Database Normalization

## Introduction

The Auto Service Database was designed using database normalization principles to reduce data duplication and maintain data consistency.

The database contains 8 main tables:

1. `clients` — stores customer information.
2. `cars` — stores information about customers' cars.
3. `employees` — stores employee information.
4. `repair_orders` — stores repair order information.
5. `services` — stores available repair services.
6. `repair_order_services` — connects repair orders with services.
7. `spare_parts` — stores spare parts information.
8. `repair_order_parts` — connects repair orders with spare parts.

## First Normal Form (1NF)

All tables have primary keys, and each column contains a single value.

There are no repeating groups or multiple values stored in one field.

## Second Normal Form (2NF)

The database tables satisfy the requirements of the First Normal Form.

In tables with composite primary keys, such as `repair_order_services` and `repair_order_parts`, all non-key attributes depend on the entire primary key.

## Third Normal Form (3NF)

The database satisfies the requirements of the Second Normal Form.

Non-key attributes depend only on the primary key. Customer, car, employee, service, and spare part information is stored in separate tables to avoid unnecessary duplication.

## Relationships Between Tables

- One client can have multiple cars.
- One car can have multiple repair orders.
- One employee can handle multiple repair orders.
- One repair order can include multiple services.
- One service can be included in multiple repair orders.
- One repair order can use multiple spare parts.
- One spare part can be used in multiple repair orders.

The many-to-many relationships are implemented using junction tables.

## Conclusion

The database structure follows the principles of 1NF, 2NF, and 3NF. This helps reduce data duplication, maintain data integrity, and make the database easier to manage.