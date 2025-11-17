-- Elevate Labs - Data Analyst Internship
-- Task 3: SQL for Data Analysis
-- Dataset: Ecommerce_SQL_Database (synthetic sample)

PRAGMA foreign_keys = ON;

-- Clean up objects so the script is idempotent
DROP VIEW IF EXISTS vw_category_sales_summary;
DROP VIEW IF EXISTS vw_customer_lifetime_value;

DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

/* ============================================================
   1. Dimension Tables
   ============================================================ */

CREATE TABLE customers (
    customer_id      INTEGER PRIMARY KEY,
    first_name       TEXT       NOT NULL,
    last_name        TEXT       NOT NULL,
    email            TEXT       NOT NULL UNIQUE,
    gender           TEXT,
    city             TEXT,
    state            TEXT,
    loyalty_tier     TEXT       DEFAULT 'Bronze',
    created_at       DATE       NOT NULL
);

CREATE TABLE categories (
    category_id   INTEGER PRIMARY KEY,
    category_name TEXT NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id      INTEGER PRIMARY KEY,
    product_name    TEXT           NOT NULL,
    category_id     INTEGER        NOT NULL,
    unit_price      DECIMAL(10,2)  NOT NULL,
    inventory_count INTEGER        NOT NULL,
    is_active       BOOLEAN        DEFAULT 1,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

/* ============================================================
   2. Fact Tables
   ============================================================ */

CREATE TABLE orders (
    order_id        INTEGER PRIMARY KEY,
    customer_id     INTEGER       NOT NULL,
    order_date      DATE          NOT NULL,
    status          TEXT          NOT NULL,
    payment_channel TEXT,
    shipping_city   TEXT,
    shipping_state  TEXT,
    order_total     DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id      INTEGER       NOT NULL,
    product_id    INTEGER       NOT NULL,
    quantity      INTEGER       NOT NULL,
    unit_price    DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id     INTEGER PRIMARY KEY,
    order_id       INTEGER       NOT NULL,
    payment_date   DATE          NOT NULL,
    amount         DECIMAL(10,2) NOT NULL,
    payment_method TEXT          NOT NULL,
    payment_status TEXT          NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE reviews (
    review_id   INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    product_id  INTEGER NOT NULL,
    rating      INTEGER CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    review_date DATE    NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)  REFERENCES products(product_id)
);

/* ============================================================
   3. Sample Data
   ============================================================ */

INSERT INTO customers (customer_id, first_name, last_name, email, gender, city, state, loyalty_tier, created_at) VALUES
(1, 'Alice',  'Nguyen', 'alice.nguyen@example.com',  'F', 'San Francisco', 'CA', 'Gold',     '2023-04-12'),
(2, 'Brian',  'Patel',  'brian.patel@example.com',   'M', 'Austin',        'TX', 'Silver',   '2023-05-03'),
(3, 'Chloe',  'Reed',   'chloe.reed@example.com',    'F', 'Seattle',       'WA', 'Gold',     '2023-07-25'),
(4, 'Diego',  'Lopez',  'diego.lopez@example.com',   'M', 'Miami',         'FL', 'Bronze',   '2023-08-10'),
(5, 'Erin',   'Kim',    'erin.kim@example.com',      'F', 'Boston',        'MA', 'Platinum', '2023-09-02'),
(6, 'Faisal', 'Khan',   'faisal.khan@example.com',   'M', 'Chicago',       'IL', 'Silver',   '2023-10-15'),
(7, 'Gita',   'Menon',  'gita.menon@example.com',    'F', 'Denver',        'CO', 'Gold',     '2023-11-01'),
(8, 'Harini', 'Rao',    'harini.rao@example.com',    'F', 'Phoenix',       'AZ', 'Bronze',   '2023-12-05'),
(9, 'Ivan',   'Petrov', 'ivan.petrov@example.com',   'M', 'New York',      'NY', 'Silver',   '2024-01-08'),
(10,'Jia',    'Li',     'jia.li@example.com',        'F', 'San Jose',      'CA', 'Bronze',   '2024-02-12');

INSERT INTO categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Home Office'),
(3, 'Beauty & Wellness'),
(4, 'Apparel'),
(5, 'Sports & Outdoors'),
(6, 'Nutrition');

INSERT INTO products (product_id, product_name, category_id, unit_price, inventory_count, is_active) VALUES
(1,  'Wireless Earbuds',             1, 120.00, 150, 1),
(2,  'Mechanical Keyboard',          2, 140.00, 100, 1),
(3,  'Organic Face Serum',           3,  45.00, 200, 1),
(4,  'Athleisure Hoodie',            4,  64.00, 250, 1),
(5,  'Trail Running Shoes',          5, 110.00, 120, 1),
(6,  'Smartwatch Pro',               1, 220.00,  85, 1),
(7,  'Ergonomic Chair',              2, 360.00,  40, 1),
(8,  'Plant Protein Powder 1kg',     6,  75.00, 180, 1),
(9,  'Insulated Water Bottle 750ml', 5,  28.00, 300, 1),
(10, 'Noise Cancelling Headphones',  1, 260.00,  60, 1);

INSERT INTO orders (order_id, customer_id, order_date, status, payment_channel, shipping_city, shipping_state, order_total) VALUES
(1,  1, '2024-01-05', 'shipped',    'Credit Card', 'San Francisco', 'CA', 248.00),
(2,  2, '2024-01-12', 'shipped',    'UPI',         'Austin',        'TX', 579.00),
(3,  3, '2024-02-01', 'processing', 'Credit Card', 'Seattle',       'WA', 288.00),
(4,  4, '2024-02-10', 'cancelled',  'PayPal',      'Miami',         'FL',  64.00),
(5,  5, '2024-02-18', 'shipped',    'Credit Card', 'Boston',        'MA', 430.00),
(6,  6, '2024-03-02', 'shipped',    'Credit Card', 'Chicago',       'IL', 625.00),
(7,  7, '2024-03-15', 'processing', 'UPI',         'Denver',        'CO', 340.00),
(8,  8, '2024-03-20', 'shipped',    'Cash',        'Phoenix',       'AZ', 260.00),
(9,  1, '2024-03-22', 'shipped',    'Credit Card', 'San Francisco', 'CA', 276.00),
(10, 9, '2024-03-28', 'pending',    'PayPal',      'New York',      'NY', 434.00);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
(1,  1, 1, 1, 120.00),
(2,  1, 4, 2,  64.00),
(3,  2, 7, 1, 360.00),
(4,  2, 3, 3,  45.00),
(5,  2, 9, 3,  28.00),
(6,  3, 5, 1, 110.00),
(7,  3, 8, 2,  75.00),
(8,  3, 9, 1,  28.00),
(9,  4, 4, 1,  64.00),
(10, 5, 6, 1, 220.00),
(11, 5, 1, 1, 120.00),
(12, 5, 3, 2,  45.00),
(13, 6,10, 1, 260.00),
(14, 6, 2, 1, 140.00),
(15, 6, 8, 3,  75.00),
(16, 7, 5, 2, 110.00),
(17, 7, 4, 1,  64.00),
(18, 7, 9, 2,  28.00),
(19, 8, 2, 1, 140.00),
(20, 8, 3, 1,  45.00),
(21, 8, 8, 1,  75.00),
(22, 9, 6, 1, 220.00),
(23, 9, 9, 2,  28.00),
(24,10, 2, 2, 140.00),
(25,10, 3, 2,  45.00),
(26,10, 4, 1,  64.00);

INSERT INTO payments (payment_id, order_id, payment_date, amount, payment_method, payment_status) VALUES
(1, 1,  '2024-01-05', 248.00, 'Credit Card', 'captured'),
(2, 2,  '2024-01-12', 579.00, 'UPI',         'captured'),
(3, 3,  '2024-02-02', 144.00, 'Credit Card', 'partial'),
(4, 4,  '2024-02-11',   0.00, 'PayPal',      'refunded'),
(5, 5,  '2024-02-18', 430.00, 'Credit Card', 'captured'),
(6, 6,  '2024-03-02', 625.00, 'Credit Card', 'captured'),
(7, 7,  '2024-03-16', 170.00, 'UPI',         'pending'),
(8, 8,  '2024-03-20', 260.00, 'Cash',        'captured'),
(9, 9,  '2024-03-23', 276.00, 'Credit Card', 'captured'),
(10,10, '2024-03-29', 200.00, 'PayPal',      'partial');

INSERT INTO reviews (review_id, customer_id, product_id, rating, review_text, review_date) VALUES
(1, 1, 1, 5, 'Great sound quality for calls and workouts.',      '2024-01-10'),
(2, 2, 7, 4, 'Supportive chair that helped my posture.',         '2024-01-20'),
(3, 3, 5, 5, 'Shoes are light and have excellent grip.',         '2024-02-05'),
(4, 5, 6, 4, 'Smartwatch keeps me on track with health goals.',  '2024-02-22'),
(5, 6,10, 5, 'Headphones block almost all ambient noise.',       '2024-03-05'),
(6, 7, 5, 4, 'Trail shoes are holding up after rough terrain.',  '2024-03-18'),
(7, 8, 2, 3, 'Keyboard feels premium but louder than expected.', '2024-03-25');

/* ============================================================
   4. SQL Queries for Analysis
   ============================================================ */

-- Query 1: Basic SELECT + WHERE + ORDER BY
SELECT order_id,
       order_date,
       shipping_state,
       order_total
FROM orders
WHERE status = 'shipped'
ORDER BY order_total DESC;

-- Query 2: Aggregation by state
SELECT shipping_state,
       COUNT(*)            AS total_orders,
       SUM(order_total)    AS revenue
FROM orders
WHERE status IN ('shipped', 'processing')
GROUP BY shipping_state
HAVING SUM(order_total) > 250
ORDER BY revenue DESC;

-- Query 3: Inner join to enrich orders with customer info
SELECT o.order_id,
       c.first_name || ' ' || c.last_name AS customer_name,
       o.status,
       SUM(oi.quantity * oi.unit_price)   AS computed_value
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY o.order_id, customer_name, o.status
ORDER BY o.order_date;

-- Query 4: LEFT JOIN to find customers without orders
SELECT c.customer_id,
       c.first_name,
       c.state,
       COALESCE(SUM(o.order_total), 0) AS lifetime_value
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.state
HAVING lifetime_value = 0;

-- Query 5: RIGHT JOIN (MySQL/PostgreSQL). For SQLite swap table order and use LEFT JOIN.
SELECT o.order_id,
       c.first_name,
       o.order_total
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.loyalty_tier = 'Gold';

-- Query 6: Subquery to find products whose average rating beats category average
SELECT p.product_id,
       p.product_name,
       ROUND(AVG(r.rating), 2) AS avg_rating
FROM products p
JOIN reviews r ON r.product_id = p.product_id
GROUP BY p.product_id, p.product_name
HAVING AVG(r.rating) >
       (SELECT AVG(r2.rating)
        FROM reviews r2
        JOIN products p2 ON p2.product_id = r2.product_id
        WHERE p2.category_id = p.category_id);

-- Query 7: Window function for running revenue (requires PostgreSQL/MySQL 8+/SQLite 3.25+)
SELECT order_id,
       order_date,
       order_total,
       SUM(order_total) OVER (ORDER BY order_date
                              ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_revenue
FROM orders
WHERE status <> 'cancelled';

-- Query 8: Create a view for category-level KPIs
CREATE VIEW vw_category_sales_summary AS
SELECT cat.category_name,
       COUNT(DISTINCT o.order_id)                     AS orders_count,
       SUM(oi.quantity)                               AS units_sold,
       SUM(oi.quantity * oi.unit_price)               AS gross_revenue,
       ROUND(AVG(oi.unit_price), 2)                   AS avg_selling_price
FROM categories cat
JOIN products p   ON p.category_id = cat.category_id
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = oi.order_id
WHERE o.status <> 'cancelled'
GROUP BY cat.category_name;

-- Query 9: View to monitor lifetime value per customer
CREATE VIEW vw_customer_lifetime_value AS
SELECT c.customer_id,
       c.first_name || ' ' || c.last_name AS customer_name,
       c.loyalty_tier,
       COUNT(DISTINCT o.order_id)         AS orders_placed,
       SUM(o.order_total)                 AS lifetime_revenue,
       ROUND(AVG(o.order_total), 2)       AS avg_order_value,
       MIN(o.order_date)                  AS first_purchase_date,
       MAX(o.order_date)                  AS most_recent_purchase_date
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, customer_name, c.loyalty_tier;

-- Query 10: Use the views for quick insights
SELECT * FROM vw_category_sales_summary ORDER BY gross_revenue DESC;
SELECT * FROM vw_customer_lifetime_value ORDER BY lifetime_revenue DESC;

-- Query 11: Inventory at risk - subquery + CASE
SELECT p.product_id,
       p.product_name,
       p.inventory_count,
       COALESCE(s.units_sold_30d, 0) AS units_sold_last_30d,
       CASE
           WHEN COALESCE(s.units_sold_30d, 0) = 0 THEN 'Monitor'
           WHEN p.inventory_count / s.units_sold_30d <= 2 THEN 'Restock ASAP'
           ELSE 'Healthy'
       END AS inventory_action
FROM products p
LEFT JOIN (
    SELECT oi.product_id,
           SUM(oi.quantity) AS units_sold_30d
    FROM order_items oi
    JOIN orders o ON o.order_id = oi.order_id
    WHERE o.order_date >= DATE('2024-02-25')
      AND o.status <> 'cancelled'
    GROUP BY oi.product_id
) s ON s.product_id = p.product_id
ORDER BY inventory_action, p.product_name;

/* ============================================================
   5. Optimization: Helpful Indexes
   ============================================================ */

CREATE INDEX idx_orders_customer_date ON orders(customer_id, order_date);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_payments_status     ON payments(payment_status);

-- End of script

