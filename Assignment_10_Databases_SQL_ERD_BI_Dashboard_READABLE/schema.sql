PRAGMA foreign_keys = ON;

CREATE TABLE customer (
    customer_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    phone TEXT
);

CREATE TABLE device (
    device_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    device_type TEXT NOT NULL,
    brand TEXT NOT NULL,
    model TEXT NOT NULL,
    serial_number TEXT UNIQUE,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE technician (
    technician_id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    specialty TEXT NOT NULL,
    hourly_rate NUMERIC NOT NULL CHECK (hourly_rate >= 0)
);

CREATE TABLE repair_order (
    repair_order_id INTEGER PRIMARY KEY,
    device_id INTEGER NOT NULL,
    technician_id INTEGER,
    opened_date DATE NOT NULL,
    completed_date DATE,
    status TEXT NOT NULL CHECK (status IN ('Open','In Progress','Completed','Cancelled')),
    problem_description TEXT NOT NULL,
    labor_hours NUMERIC NOT NULL DEFAULT 0 CHECK (labor_hours >= 0),
    FOREIGN KEY (device_id) REFERENCES device(device_id),
    FOREIGN KEY (technician_id) REFERENCES technician(technician_id)
);

CREATE TABLE part (
    part_id INTEGER PRIMARY KEY,
    part_name TEXT NOT NULL,
    unit_cost NUMERIC NOT NULL CHECK (unit_cost >= 0),
    unit_price NUMERIC NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE repair_order_part (
    repair_order_id INTEGER NOT NULL,
    part_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (repair_order_id, part_id),
    FOREIGN KEY (repair_order_id) REFERENCES repair_order(repair_order_id) ON DELETE CASCADE,
    FOREIGN KEY (part_id) REFERENCES part(part_id)
);

CREATE TABLE invoice (
    invoice_id INTEGER PRIMARY KEY,
    repair_order_id INTEGER NOT NULL UNIQUE,
    invoice_date DATE NOT NULL,
    labor_amount NUMERIC NOT NULL CHECK (labor_amount >= 0),
    parts_amount NUMERIC NOT NULL CHECK (parts_amount >= 0),
    tax_amount NUMERIC NOT NULL CHECK (tax_amount >= 0),
    total_amount NUMERIC NOT NULL CHECK (total_amount >= 0),
    payment_status TEXT NOT NULL CHECK (payment_status IN ('Unpaid','Paid','Refunded')),
    FOREIGN KEY (repair_order_id) REFERENCES repair_order(repair_order_id)
);
