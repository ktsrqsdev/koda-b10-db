CREATE TABLE sales (
    sale_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    product VARCHAR(100) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price_per_unit FLOAT NOT NULL CHECK (price_per_unit > 0.00),
    sale_date TIMESTAMP NOT NULL
);

INSERT INTO sales (customer_id, product, quantity, price_per_unit, sale_date)
VALUES
    (101, 'Keyboard', 2, 25.00, '2024-04-01'),
    (102, 'Mouse', 1, 15.00, '2024-04-01'),
    (101, 'Monitor', 1, 200.00, '2024-04-02'),
    (103, 'Keyboard', 1, 25.00, '2024-04-02'),
    (101, 'Mouse', 3, 15.00, '2024-04-03'); 

-- cari customer yang membeli keyboard dengan total harga pembelian > 30

WITH keyboard_total AS (
    SELECT 
        customer_id, 
        SUM(quantity * price_per_unit) AS total_price
    FROM sales
    WHERE product = 'Keyboard'
    GROUP BY customer_id
)
SELECT 
    customer_id, 
    total_price
FROM keyboard_total
WHERE total_price > 30;

-- cari product yang hanya terjual 1 kali dan siapa pembelinya

-- WITH sold_once AS (
--     SELECT product
--     FROM sales
--     GROUP BY product
--     HAVING COUNT(*) = 1
-- )
-- SELECT s.product, s.customer_id
-- FROM sales s
-- JOIN sold_once o ON o.product = s.product;

WITH sold_once AS (
    SELECT
        product,
        COUNT(*) AS total_sold
    FROM sales
    GROUP BY product
)
SELECT
    s.product,
    s.customer_id
FROM sales s
JOIN sold_once o ON o.product = s.product
WHERE o.total_sold = 1;


-- cari total penjualan tiap product yang minimal terjual 7 unit

CREATE TABLE Products2 (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price INT NOT NULL CHECK (price > 0)
);

CREATE TABLE Sales2 (
    id SERIAL PRIMARY KEY,
    product_id INT REFERENCES Products2(id) NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0)
);

INSERT INTO Products2 (name, price)
VALUES ('Laptop', 1000), ('Phone', 600), ('Tablet', 400);

INSERT INTO Sales2 (product_id, quantity)
VALUES (1, 5), (2, 10), (3, 7), (1, 3);

-- WITH unit_total AS (
--     SELECT 
--         product_id, 
--         SUM(quantity) AS "unit_sold"
--     FROM Sales2
--     GROUP BY product_id
--     HAVING SUM(quantity) >= 7
-- )
-- SELECT 
--     p.name,
--     ut.unit_sold,
--     ut.unit_sold * p.price AS "total_sales"
-- FROM unit_total ut
-- JOIN Products2 p ON p.id = ut.product_id;


WITH unit_total AS (
    SELECT
        product_id,
        SUM(quantity) AS unit_sold
    FROM Sales2
    GROUP BY product_id
)
SELECT
    p.name,
    ut.unit_sold,
    ut.unit_sold * p.price AS total_sales
FROM unit_total ut
JOIN Products2 p ON p.id = ut.product_id
WHERE ut.unit_sold >= 7;