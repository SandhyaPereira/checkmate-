-- Assignment 10 - SQL depth + CRUD
PRAGMA foreign_keys = ON;

-- CRUD: SELECT
SELECT customer_id, first_name, last_name, email
FROM customer
ORDER BY last_name, first_name;

-- CRUD: INSERT (run inside a transaction if you only want to practice)
INSERT INTO customer (customer_id, first_name, last_name, email, phone)
VALUES (99, 'Demo', 'Customer', 'demo.customer@example.com', '555-0199');

-- CRUD: UPDATE
UPDATE customer
SET phone = '555-0200'
WHERE customer_id = 99;

-- CRUD: DELETE
DELETE FROM customer
WHERE customer_id = 99;

-- Q1: Revenue per technician (JOIN + GROUP BY + SUM + ORDER BY)
SELECT
    t.technician_id,
    t.full_name,
    ROUND(SUM(i.total_amount), 2) AS revenue
FROM technician t
JOIN repair_order ro ON ro.technician_id = t.technician_id
JOIN invoice i ON i.repair_order_id = ro.repair_order_id
GROUP BY t.technician_id, t.full_name
ORDER BY revenue DESC;

-- Q2: Most-repaired device type (JOIN + COUNT + GROUP BY)
SELECT
    d.device_type,
    COUNT(*) AS completed_repairs
FROM repair_order ro
JOIN device d ON d.device_id = ro.device_id
WHERE ro.status = 'Completed'
GROUP BY d.device_type
ORDER BY completed_repairs DESC, d.device_type
LIMIT 1;

-- Q3: Average repair turnaround by device type (AVG + julianday date math)
SELECT
    d.device_type,
    ROUND(AVG(julianday(ro.completed_date) - julianday(ro.opened_date)), 2) AS avg_turnaround_days
FROM repair_order ro
JOIN device d ON d.device_id = ro.device_id
WHERE ro.status = 'Completed'
GROUP BY d.device_type
ORDER BY avg_turnaround_days;

-- Q4: Aggregate invoice statistics (COUNT / SUM / AVG / MAX / MIN)
SELECT
    COUNT(*) AS invoice_count,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_invoice,
    ROUND(MAX(total_amount), 2) AS max_invoice,
    ROUND(MIN(total_amount), 2) AS min_invoice
FROM invoice
WHERE payment_status = 'Paid';

-- Q5: Customers whose paid spend is above average customer spend (subquery)
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    ROUND(SUM(i.total_amount), 2) AS customer_spend
FROM customer c
JOIN device d ON d.customer_id = c.customer_id
JOIN repair_order ro ON ro.device_id = d.device_id
JOIN invoice i ON i.repair_order_id = ro.repair_order_id
WHERE i.payment_status = 'Paid'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(i.total_amount) > (
    SELECT AVG(customer_total)
    FROM (
        SELECT SUM(i2.total_amount) AS customer_total
        FROM customer c2
        JOIN device d2 ON d2.customer_id = c2.customer_id
        JOIN repair_order ro2 ON ro2.device_id = d2.device_id
        JOIN invoice i2 ON i2.repair_order_id = ro2.repair_order_id
        WHERE i2.payment_status = 'Paid'
        GROUP BY c2.customer_id
    )
)
ORDER BY customer_spend DESC;

-- Q6: Open work queue by technician
SELECT
    COALESCE(t.full_name, 'Unassigned') AS technician,
    COUNT(*) AS open_orders
FROM repair_order ro
LEFT JOIN technician t ON t.technician_id = ro.technician_id
WHERE ro.status IN ('Open','In Progress')
GROUP BY COALESCE(t.full_name, 'Unassigned')
ORDER BY open_orders DESC;

-- Q7: Parts usage and sales value
SELECT
    p.part_name,
    SUM(rop.quantity) AS units_used,
    ROUND(SUM(rop.quantity * p.unit_price), 2) AS parts_sales_value
FROM repair_order_part rop
JOIN part p ON p.part_id = rop.part_id
GROUP BY p.part_id, p.part_name
ORDER BY parts_sales_value DESC;
