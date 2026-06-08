USE online_store;
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50)
);
-- Inserting the Sample Data to the customers
INSERT INTO customers (id, first_name, last_name)
VALUES
(1, 'John', 'Doe'),
(2, 'Jane', 'Smith'),
(3, 'Alice', 'Smith'),
(4, 'Bob', 'Brown');


CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT NULL,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Inserting the Sample Data to the orders:
INSERT INTO orders (id, customer_id, order_date, total_amount)
VALUES
(1, 1, '2023-01-01', 100.00),
(2, 1, '2023-02-01', 150.00),
(3, 2, '2023-01-01', 200.00),
(4, 3, '2023-04-01', 250.00),
(5, 3, '2023-04-01', 300.00),
(6, NULL, '2023-04-01', 100.00);

-- Task 1: verifying customers table
SELECT * FROM customers;
SELECT * FROM orders;

-- Task 1: Using INNER JOIN statements to combine data from multiple tables
SELECT
    orders.id AS order_id,
    customers.first_name,
    customers.last_name,
    orders.order_date,
    orders.total_amount
FROM orders
INNER JOIN customers
ON orders.customer_id = customers.id
-- Task-2: Writing the GROUPs BY queries with aggregate functions like SUM and COUNT
--  Total spent by customer
SELECT customer_id,
       SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id;

-- Task- 3:Count order per customer
SELECT customer_id,
COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id;

-- 3. Apply WHERE and HAVING clauses to filter data
-- Task 4: using WHERE clauses
SELECT customer_id,
       SUM(total_amount) AS total_spent
FROM orders
WHERE total_amount > 200
GROUP BY customer_id;

-- task 5: using HAVING clauses , customer spending more than 200
SELECT customer_id,
       SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 200;

-- 4. Practice using SubQueries
-- Task 6: Orders greater than average -- Scalar Subqueries

SELECT id, order_date, total_amount
FROM orders
WHERE total_amount >= (SELECT AVG(total_amount) FROM orders);

-- Task 7: Orders by customers named Smith -- Column subquery

SELECT id,
       order_date,
       total_amount,
       customer_id
FROM orders
WHERE customer_id IN
(
    SELECT id
    FROM customers
    WHERE last_name = 'Smith'
);

-- Task-8 : Table Subquery
SELECT order_date
FROM
    (
        SELECT id,
               order_date,
               total_amount
        FROM orders
    ) AS order_summary;















































