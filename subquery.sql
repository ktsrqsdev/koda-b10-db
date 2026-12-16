CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price INT NOT NULL CHECK (price > 0)
);

INSERT INTO products (product_name, price)
VALUES ('Laptop', 1000), ('Mouse', 50), ('Keyboard', 200);

UPDATE products
SET price = 700
WHERE product_name = 'Keyboard';

SELECT product_id, product_name, price
FROM products
WHERE price > (SELECT AVG(price) FROM products);




CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    customer_id INT NOT NULL,
    amount INT NOT NULL CHECK (amount > 0)
);

INSERT INTO transactions(customer_id, amount)
VALUES (101,500), (101, 300), (102, 150);

SELECT t.transaction_id, t.customer_id, t.amount
FROM transactions t
WHERE t.amount > (
    SELECT AVG(t2.amount)
    FROM transactions t2
    WHERE t2.customer_id = t.customer_id
);

