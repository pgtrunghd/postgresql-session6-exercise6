CREATE TABLE Orders (
    id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount NUMERIC(10, 2)
);

INSERT INTO
    Orders (customer_id, order_date, total_amount)
VALUES
    (101, '2024-03-15', 15000000.00),
    (102, '2024-07-20', 42000000.00),
    (103, '2025-01-10', 25000000.00),
    (104, '2025-05-12', 30000000.00),
    (101, '2025-09-05', 8500000.00),
    (105, '2026-02-18', 12000000.00),
    (102, '2026-04-22', 15000000.00),
    (106, '2026-05-01', 60000000.00),
    (103, '2025-11-30', 45000000.00),
    (104, '2026-05-28', 9500000.00);

SELECT
    SUM(total_amount) AS total_revenue,
    COUNT(id) AS total_orders,
    AVG(total_amount) AS average_order_value
FROM
    Orders;

SELECT
    EXTRACT(
        YEAR
        FROM
            order_date
    ) AS year,
    SUM(total_amount) AS total_revenue
FROM
    Orders
GROUP BY
    EXTRACT (
        YEAR
        FROM
            order_date
    )
HAVING
    SUM(total_amount) > 50000000;

SELECT
    id,
    customer_id,
    order_date,
    total_amount
FROM
    Orders
ORDER BY
    total_amount DESC
LIMIT
    5;
