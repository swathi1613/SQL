-- Task 1: Create the Product Table
CREATE TABLE lab_products (
    product_sku VARCHAR(50) PRIMARY KEY,
    product_serial_code VARCHAR(100) NOT NULL,
    wholesale_cost DECIMAL(10,2)
);

-- Task 2: Insert Sample Records
INSERT INTO lab_products
    (product_sku, product_serial_code, wholesale_cost)
VALUES
    ('SKU-100', 'SER-999-AAA', 45.00),
    ('SKU-200', 'SER-888-BBB', 120.50);

-- Task 3: Create an Index on product_serial_code
CREATE INDEX idx_products_serial
ON lab_products(product_serial_code);

-- Task 4: Verify the Index Exists in PostgreSQL System Catalog
SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE tablename = 'lab_products';

-- Task 5: Run the Filtered Lookup Query
SELECT *
FROM lab_products
WHERE product_serial_code = 'SER-888-BBB';