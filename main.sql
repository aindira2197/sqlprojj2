CREATE TABLE customers (
    id INT,
    name VARCHAR(50)
);

CREATE TABLE orders (
    id INT,
    customer_id INT
);

INSERT INTO customers VALUES
(1,'Ali'),(2,'Vali');

INSERT INTO orders VALUES
(1,1),(2,1),(3,1),(4,2);

SELECT c.name, COUNT(o.id) AS total_orders
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
GROUP BY c.name
HAVING COUNT(o.id) > 2;
