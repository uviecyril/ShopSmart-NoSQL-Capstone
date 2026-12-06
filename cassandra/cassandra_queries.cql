-- ShopSmart - Smart Retail Store Analytics
-- Student: Cyril Edemu
-- Course: ITDS 1374
-- Houston City College - Fall 2026
-- Database: Apache Cassandra (Astra DB)
-- Individual Capstone Project

USE shopsmart;

-- 1. CREATE DAILY SALES TABLE
-- Partition key: sale_date
-- Clustering key: product_id

CREATE TABLE IF NOT EXISTS daily_sales (
    sale_date date,
    product_id text,
    product_name text,
    quantity_sold int,
    unit_price decimal,
    total_sales decimal,
    PRIMARY KEY ((sale_date), product_id)
);

-- 2. CREATE INVENTORY TABLE

CREATE TABLE IF NOT EXISTS inventory (
    product_id text PRIMARY KEY,
    product_name text,
    stock_quantity int,
    reorder_level int,
    warehouse_location text,
    last_updated timestamp
);

-- 3. INSERT DAILY SALES DATA

INSERT INTO daily_sales (
    sale_date, product_id, product_name,
    quantity_sold, unit_price, total_sales
) VALUES (
    '2026-11-23', 'P001', 'Wireless Mouse',
    2, 25.99, 51.98
);

INSERT INTO daily_sales (
    sale_date, product_id, product_name,
    quantity_sold, unit_price, total_sales
) VALUES (
    '2026-11-23', 'P002', 'Mechanical Keyboard',
    3, 79.99, 239.97
);

INSERT INTO daily_sales (
    sale_date, product_id, product_name,
    quantity_sold, unit_price, total_sales
) VALUES (
    '2026-11-23', 'P003', 'Ergonomic Office Chair',
    2, 149.99, 299.98
);

-- 4. INSERT INVENTORY DATA

INSERT INTO inventory (
    product_id, product_name, stock_quantity,
    reorder_level, warehouse_location, last_updated
) VALUES (
    'P001', 'Wireless Mouse', 48,
    10, 'Houston', toTimestamp(now())
);

INSERT INTO inventory (
    product_id, product_name, stock_quantity,
    reorder_level, warehouse_location, last_updated
) VALUES (
    'P002', 'Mechanical Keyboard', 27,
    10, 'Houston', toTimestamp(now())
);

INSERT INTO inventory (
    product_id, product_name, stock_quantity,
    reorder_level, warehouse_location, last_updated
) VALUES (
    'P003', 'Ergonomic Office Chair', 8,
    10, 'Houston', toTimestamp(now())
);

-- 5. READ SALES AND INVENTORY

SELECT * FROM daily_sales;

SELECT * FROM inventory;

-- 6. UPDATE INVENTORY

UPDATE inventory
SET stock_quantity = 48
WHERE product_id = 'P001';

-- 7. DELETE TEMPORARY TEST RECORD

DELETE FROM inventory
WHERE product_id = 'TEST001';

-- 8. QUERY SALES BY DATE

SELECT * FROM daily_sales
WHERE sale_date = '2026-11-23';

-- 9. CALCULATE TOTAL DAILY REVENUE

SELECT SUM(total_sales) AS daily_revenue
FROM daily_sales
WHERE sale_date = '2026-11-23';

-- Result: 591.93

-- 10. CALCULATE TOTAL UNITS SOLD

SELECT SUM(quantity_sold) AS total_units_sold
FROM daily_sales
WHERE sale_date = '2026-11-23';

-- Result: 7

-- 11. INVENTORY REORDER ANALYSIS

SELECT product_id, product_name,
       stock_quantity, reorder_level
FROM inventory
WHERE product_id = 'P003';

-- Stock quantity: 8
-- Reorder level: 10
-- Recommendation: Replenish inventory

-- End of Cassandra demonstration
