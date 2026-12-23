-- TASK 3: SQL FOR DATA ANALYSIS
-- Database: Ecommerce Database
-- Tool: SQLite

-- 1. SELECT
SELECT * FROM customers;

-- 2. WHERE
SELECT *
FROM products
WHERE price > 5000;

-- 3. ORDER BY
SELECT *
FROM products
ORDER BY price DESC;

-- 4. GROUP BY
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

-- 5. SUM - Total Revenue
SELECT SUM(products.price * order_items.quantity) AS total_revenue
FROM order_items
INNER JOIN products
ON order_items.product_id = products.product_id;

-- 6. AVG - Average Product Price
SELECT AVG(price) AS average_price
FROM products;

-- 7. INNER JOIN
SELECT customers.customer_name,
       orders.order_id,
       orders.order_date
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

-- 8. LEFT JOIN
SELECT customers.customer_name,
       orders.order_id
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

-- 9. RIGHT JOIN
SELECT products.product_name,
       order_items.order_id
FROM order_items
RIGHT JOIN products
ON order_items.product_id = products.product_id;

-- 10. SUBQUERY
SELECT product_name, price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- 11. CREATE VIEW
CREATE VIEW customer_orders AS
SELECT customers.customer_name,
       orders.order_id,
       orders.order_date
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

-- 12. VIEW
SELECT * FROM customer_orders;

-- 13. CREATE INDEX
CREATE INDEX idx_customer_city
ON customers(city);

-- 14. SEARCH USING INDEXED COLUMN
SELECT *
FROM customers
WHERE city = 'Bangalore';